import { createApp, analytics, genie, server } from '@databricks/appkit';
import { registrarRotaScore } from './routes/score';

createApp({
  plugins: [
    analytics(),
    genie(),
    server(),
  ],
  cache: { enabled: false },
  onPluginsReady(appkit) {
    registrarRotaScore(appkit);
  },
}).catch(console.error);

