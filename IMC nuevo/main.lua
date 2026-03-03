display.setDefault("background", 0, 0, 0) 

local titulo = display.newText({
    text = "Calculadora de IMC",
    x = display.contentCenterX,
    y = 50,
    font = native.systemFontBold,
    fontSize = 28
})
titulo:setFillColor(1)


local peso = native.newTextField(display.contentCenterX, 110, 220, 40)
peso.placeholder = "Peso (kg)"
peso.inputType = "decimal"

local altura = native.newTextField(display.contentCenterX, 170, 220, 40)
altura.placeholder = "Altura (m)"
altura.inputType = "decimal"


local radio = 80
local centroY = 300

local circuloFondo = display.newCircle(display.contentCenterX, centroY, radio)
circuloFondo:setFillColor(0.15)
circuloFondo.strokeWidth = 12
circuloFondo:setStrokeColor(0.3)


local circuloProgreso = display.newCircle(display.contentCenterX, centroY, radio)
circuloProgreso:setFillColor(0,0,0,0)
circuloProgreso.strokeWidth = 12
circuloProgreso:setStrokeColor(0,1,0)


local resultado = display.newText({
    text = "IMC: --",
    x = display.contentCenterX,
    y = centroY - 15,
    font = native.systemFontBold,
    fontSize = 20
})
resultado:setFillColor(1)

local porcentajeTexto = display.newText({
    text = "0%",
    x = display.contentCenterX,
    y = centroY + 20,
    font = native.systemFontBold,
    fontSize = 18
})
porcentajeTexto:setFillColor(1)



local function calcularIMC()

    local p = tonumber(peso.text)
    local h = tonumber(altura.text)

    if peso.text == "" or altura.text == "" then
        resultado.text = "Completa todos los campos"
        return
    end

    if not p or not h then
        resultado.text = "Usa solo números"
        return
    end

    if h <= 0 then
        resultado.text = "Altura inválida"
        return
    end

    local imc = p / (h * h)
    imc = math.floor(imc * 10) / 10

    local categoria = ""
    local r,g,b = 0,1,0

    if imc < 18.5 then
        categoria = "Bajo peso"
        r,g,b = 1,1,0 -- amarillo

    elseif imc < 25 then
        categoria = "Peso normal"
        r,g,b = 0,1,0 -- verde

    elseif imc < 30 then
        categoria = "Sobrepeso"
        r,g,b = 1,0.5,0 -- naranja
    else
        categoria = "Obesidad"
        r,g,b = 1,0,0 -- rojo
    end

    resultado.text = "IMC: "..imc.." ("..categoria..")"

    circuloProgreso:setStrokeColor(r,g,b)
    
    local porcentaje = math.min((imc / 40) * 100, 100)
    porcentaje = math.floor(porcentaje)

    porcentajeTexto.text = porcentaje.."%"

    circuloProgreso.strokeWidth = 12 + (porcentaje * 0.25)
end

local function limpiar()
    peso.text = ""
    altura.text = ""
    resultado.text = "IMC: --"
    porcentajeTexto.text = "0%"
    circuloProgreso:setStrokeColor(0.3)
    circuloProgreso.strokeWidth = 12
end



local btnCalcular = display.newRoundedRect(display.contentCenterX, 450, 200, 50, 12)
btnCalcular:setFillColor(0, 0.7, 0)

local txtCalcular = display.newText({
    text = "Calcular IMC",
    x = display.contentCenterX,
    y = 450,
    font = native.systemFontBold,
    fontSize = 22
})

btnCalcular:addEventListener("tap", calcularIMC)

local btnLimpiar = display.newRoundedRect(display.contentCenterX, 520, 200, 50, 12)
btnLimpiar:setFillColor(0.8, 0.6, 0)

local txtLimpiar = display.newText({
    text = "Limpiar",
    x = display.contentCenterX,
    y = 520,
    font = native.systemFontBold,
    fontSize = 22
})

btnLimpiar:addEventListener("tap", limpiar)