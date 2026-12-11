import net from "node:net";

const REDIS_HOST = process.env.REDIS_HOST || "";
const REDIS_PORT = Number(process.env.REDIS_PORT || 6379);
const TIMEOUT_MS = 350;

function encodeResp(args) {
  let out = `*${args.length}\r\n`;
  for (const arg of args) {
    const buf = Buffer.from(String(arg), "utf8");
    out += `$${buf.length}\r\n${buf.toString("utf8")}\r\n`;
  }
  return out;
}

function sendCommand(args) {
  if (!REDIS_HOST) return Promise.resolve(null);
  return new Promise((resolve) => {
    let settled = false;
    const done = (val) => {
      if (settled) return;
      settled = true;
      socket.destroy();
      resolve(val);
    };

    const socket = net.createConnection({ host: REDIS_HOST, port: REDIS_PORT });
    socket.setTimeout(TIMEOUT_MS);

    let buffer = Buffer.alloc(0);

    socket.on("connect", () => {
      socket.write(encodeResp(args));
    });

    socket.on("data", (chunk) => {
      buffer = Buffer.concat([buffer, chunk]);
      const str = buffer.toString("utf8");
      if (str.startsWith("+") || str.startsWith(":") || str.startsWith("-")) {
        const nl = str.indexOf("\r\n");
        if (nl !== -1) {
          if (str.startsWith("-")) return done(null);
          return done(str.slice(1, nl));
        }
      } else if (str.startsWith("$")) {
        const nl = str.indexOf("\r\n");
        if (nl !== -1) {
          const len = Number(str.slice(1, nl));
          if (len === -1) return done(null);
          const bodyStart = nl + 2;
          if (buffer.length >= bodyStart + len + 2) {
            return done(buffer.subarray(bodyStart, bodyStart + len).toString("utf8"));
          }
        }
      }
    });

    socket.on("timeout", () => done(null));
    socket.on("error", () => done(null));
    socket.on("end", () => done(null));
  });
}

export async function redisGetJson(key) {
  try {
    const raw = await sendCommand(["GET", key]);
    return raw ? JSON.parse(raw) : null;
  } catch {
    return null;
  }
}

export async function redisSetJson(key, value, ttlSec = 120) {
  try {
    await sendCommand(["SETEX", key, String(Math.max(1, Math.floor(ttlSec))), JSON.stringify(value)]);
  } catch {
    // Fail-open: Redis is volatile RAM cache, never block core requests
  }
}

export async function redisDel(key) {
  try {
    await sendCommand(["DEL", key]);
  } catch {
    // Fail-open
  }
}

export async function redisPing() {
  const pong = await sendCommand(["PING"]);
  return pong === "PONG";
}
