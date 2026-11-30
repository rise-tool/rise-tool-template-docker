import { Hono } from 'hono'
import { serve } from '@hono/node-server'
// import config from '../etc/app.config.json' with { type: 'json' }
// import secret from '../etc/app.secret.json' with { type: 'json' }
import config from '/workspace/etc/app.config.json' with { type: 'json' }
import secret from '/workspace/etc/app.secret.json' with { type: 'json' }

const app = new Hono()

const { SERVER_PORT, SERVER_TEXT } = config
const { SERVER_USERNAME } = secret

app.get('/', (c) => c.text(SERVER_TEXT))

app.get('/user', (c) => c.text(`SERVER_USERNAME: ${SERVER_USERNAME}`))

serve({ fetch: app.fetch, port: SERVER_PORT })
