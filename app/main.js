import { Hono } from 'hono'
import { serve } from '@hono/node-server'
import config from '../etc/app.config.json' with { type: 'json' }

const app = new Hono()

const { SERVER_PORT, SERVER_TEXT } = config

app.get('/', (c) => c.text(SERVER_TEXT))

serve({ fetch: app.fetch, port: SERVER_PORT })
