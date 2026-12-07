import fs from "node:fs";
import path from "node:path";
import { createServiceApp, startGracefulServer } from "./createApp.js";
import { logJson } from "./core/logger.js";
import { initPools } from "./infra/db.js";
import { getStorage } from "./infra/storage.js";
import { createMediaRouter } from "./routes/mediaRoutes.js";

const STATIC_IMAGES_DIR = process.env.STATIC_IMAGES_DIR || "/app/static-images";

async function syncStaticImagesToMinio(storage) {
  if (!fs.existsSync(STATIC_IMAGES_DIR)) return;
  const files = fs.readdirSync(STATIC_IMAGES_DIR).filter((f) => /\.(webp|png|jpe?g|svg)$/i.test(f));
  let uploaded = 0;
  for (const name of files) {
    const ext = path.extname(name).toLowerCase();
    const mime =
      ext === ".webp"
        ? "image/webp"
        : ext === ".png"
        ? "image/png"
        : ext === ".svg"
        ? "image/svg+xml"
        : "image/jpeg";
    const buf = fs.readFileSync(path.join(STATIC_IMAGES_DIR, name));
    await storage.put(`images/${name}`, buf, mime);
    uploaded += 1;
  }
  logJson("INFO", "static_images_synced_to_object_storage", { count: uploaded, bucket_prefix: "images/" });
}

const app = createServiceApp("media-service", {
  routers: [createMediaRouter()],
  jsonLimit: "8mb",
  checkDb: true,
  checkStorage: true,
});

startGracefulServer(app, "media-service", async () => {
  initPools();
  const storage = getStorage();
  await storage.ensureReady();
  await syncStaticImagesToMinio(storage);
});
