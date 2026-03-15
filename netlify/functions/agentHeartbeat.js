
import { createClient } from "@supabase/supabase-js"

const supabase = createClient(
process.env.SUPABASE_URL,
process.env.SUPABASE_KEY
)

export async function handler(event){

const data = JSON.parse(event.body)

await supabase
.from("monitoring_devices")
.upsert({
computer_name:data.computer,
last_seen:new Date()
})

return { statusCode:200, body:"ok" }

}
