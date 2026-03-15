
import { createClient } from "@supabase/supabase-js"

const supabase = createClient(
process.env.SUPABASE_URL,
process.env.SUPABASE_KEY
)

export async function handler(event){

const data = JSON.parse(event.body)

const { error } = await supabase
.from("repair_tickets")
.insert([data])

if(error){
return { statusCode:500, body:error.message }
}

return { statusCode:200, body:"ticket created" }

}
