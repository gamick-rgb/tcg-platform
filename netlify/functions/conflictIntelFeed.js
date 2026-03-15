
export async function handler(){

const signals = [
{ region:"Eastern Europe", level:"elevated" },
{ region:"Middle East", level:"monitoring" },
{ region:"Cyber Threat", level:"high" }
]

return {
statusCode:200,
body:JSON.stringify(signals)
}

}
