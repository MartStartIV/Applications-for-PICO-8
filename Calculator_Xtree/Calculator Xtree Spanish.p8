pico-8 cartridge // http://pico-8.com
version 43
__lua__
-- Codigo creado y llevado a cabo por MartStartIV encojunto con la IA
-- Licencia utilizada: GPL-3.0 license

-- =========================================================
-- CALCULATOR XTREE FORCE [v0.11]
-- PARTE 1: CORE DE INICIALIZACIÓN Y CONFIGURACIÓN DE GRIDS
-- =========================================================

function _init()
  -- Información del Sistema
  id_nombre = "XTREE FORCE"
  id_version = "V0.11"
  
  -- Modos de Ejecución (0: Estándar, 1: Científico, 2: Acerca de, 3: Historial)
  modo_actual = 0 
  
  -- Gestión de Valores y Registros (Memoria Operacional)
  v_pantalla = "0"     
  v_historial = ""    
  memoria = 0         
  
  -- Variables de control de flujo matemático
  n1 = 0 n2 = 0 op = ""
  limpiar_pantalla = false
  tiene_punto = false
  bloqueo_a = false       -- Antirrepetidor para el botón A
  bloqueo_b = false       -- Seguro de frame inicial para evitar ráfagas del botón B
  delay_historial = 0     
  
  -- Cadena de texto para el reloj limpio
  str_reloj = "00:00:00"
  
  -- SISTEMA DE TEMAS DE COLOR MODERNOS (10 Temas)
  temas = {
    {1, 0, 11, 2, 7},   -- 1: Neon Midnight
    {0, 5, 14, 1, 7},   -- 2: Cyber Punk
    {4, 15, 0, 13, 7},  -- 3: Chocolate Mint
    {13, 1, 10, 12, 7}, -- 4: Forest Mist
    {15, 7, 2, 14, 0},  -- 5: Light Mode Retro
    {0, 1, 8, 2, 7},    -- 6: Blood Vapor
    {5, 0, 9, 1, 10},   -- 7: Toxic Waste
    {0, 2, 12, 4, 7},   -- 8: Deep Ocean
    {15, 14, 8, 9, 7},  -- 9: Sunset Peach
    {0, 4, 10, 5, 7},   -- 10: Matrix Terminal
    {3, 11, 3, 1, 11},  -- 11: Classic GameBoy (Muted Greens)
    {0, 12, 7, 13, 12}, -- 12: Synthwave Dream (Purple & Cyan)
    {0, 8, 14, 2, 8},   -- 13: Magma Chamber (Dark Red & Gold)
    {15, 4, 14, 0, 7},  -- 14: Blueprint Tech (Industrial Blue)
    {1, 5, 6, 2, 14},   -- 15: Frozen Tundra (Arctic Chill)
    {0, 9, 10, 4, 9},   -- 16: Radioactive (Lime & Carbon)
    {2, 13, 7, 14, 2}   -- 17: Pastel Sorbet (Soft Violet)
  }
  idx_tema = 1

  -- Nombres de los temas (Mantener el mismo orden que la lista de temas)
  nombres_temas = {
    "neon midnight", "cyber punk", "choco mint", "forest mist", 
    "light retro", "blood vapor", "toxic waste", "deep ocean", 
    "sunset peach", "matrix term", "classic gb", "synthwave", 
    "magma chamb", "blueprint", "frozen tund", "radioactive", "pastel sorb"
  }

  -- control de tiempo para los besos de la ranita (60 fps = 1 segundo)
  cronometro_beso = 0
  tiempo_proximo_beso = 5400 -- 5400 frames = 1 minuto y medio (primer beso)
  estado_beso = 0            -- 0: normal, >0: animando el beso y corazón
  
  -- SISTEMA DE PERSISTENCIA EXTENDIDO NATIVO
  cartdata("xtree_force_calc")
  
  -- Diccionario de compresión de 4 bits para ahorrar espacio físico (Máx 15 símbolos)
  -- Permite meter 8 caracteres por cada ranura de PICO-8
  comp_dict = {"0","1","2","3","4","5","6","7","8","9",".","-","+","*","/",
               "=","^","M","O","D","S","I","N","C","A","T","G","L","E","X","P","R","V","(",")"," "}
  
  -- Carga del Tema Seguro
  local tema_guardado = dget(0)
  if tema_guardado and tema_guardado >= 1 and tema_guardado <= #temas then
    idx_tema = tema_guardado
  end
  
  -- Carga de Estadísticas de la Ranita y Estructura del Historial
  ops_totales = dget(1) or 0
  hist_total = dget(2) or 0  
  hist_lista = {}            
  hist_idx = 1
            
  
  -- Validación de seguridad adaptada al límite físico real comprimido (Máximo 30)
  if hist_total == nil or hist_total < 0 or hist_total > 30 then
    hist_total = 0
    dset(2, 0)
  end
  
  -- Carga Directa de Alta Precisión Decimal (Picante8-MIPS Safe)
  if hist_total > 0 then
    for i=1, min(hist_total, 30) do
      local base_registro = 3 + (i - 1) * 2
      local r1 = dget(base_registro) or 0
      local r2 = dget(base_registro + 1) or 0
      
      -- Si r2 contiene nuestra marca especial (99), reconstruimos el decimal exacto
      if r2 == 99 or r2 == -99 then
        local signo = (r2 < 0) and -1 or 1
        local valor_reconstruido = r1 * signo
        add(hist_lista, ajustar_resultado(valor_reconstruido))
      -- Si es un registro antiguo o vacío, no lo agrega para evitar basura visual
      elseif r1 != 0 or r2 != 0 then
        add(hist_lista, ajustar_resultado(r1))
      end
    end
    hist_total = #hist_lista
    dset(2, hist_total)
  end

  reg_desde_borrado = 10 
  borrados_seguidos = 0
  -- Nueva variable para controlar el desplazamiento visual de la lista
  hist_scroll = 0

  
  -- ESTRUCTURA DEL TECLADO DINÁMICO (Grid Adaptativo 4x5 Pulido)
  pad_estandar = {
    {"C",2},   {"DEL",2}, {"M+",2},  {"/",1},
    {"7",0},   {"8",0},   {"9",0},   {"*",1},
    {"4",0},   {"5",0},   {"6",0},   {"-",1},
    {"1",0},   {"2",0},   {"3",0},   {"+",1},
    {"+/-",2}, {"0",0},   {".",2},   {"=",2}
  }
  
  pad_cientifico = {
    {"SIN",3},  {"COS",3},  {"TAN",3},  {"^",3},    
    {"ASN",3},  {"ACS",3},  {"ATN",3},  {"SQRT",3}, 
    {"LN",3},   {"LOG",3},  {"EXP",3},  {"ABS",3},
    {"PI",0},   {"E",0},    {"MOD",3},  {"1/X",3},  
    {"PI2",3},  {"RND",3},  {"FACT",3}, {"RET",2}   
  }
  
  -- Coordenadas del Cursor de las Botoneras
  cx = 0 cy = 0
  max_cx = 4 max_cy = 5 
  
  -- Mascota Oficial (Ranita Xtree)
  ranita_x = 114 ranita_y = 114 ranita_anim = 0 

  -- [MEJORA GATO] - VARIABLES DE CONTROL DE EVENTO Y MINIJUEGO
  ani_gato_frames = 0   -- Contador de tiempo para la cinemática en el centro
  gato_tablero = {}     -- Matriz de 3x3 (0: Vacío, 1: Usuario "X", 2: Ranita "O")
  gato_cx = 0           -- Cursor X en el tablero del gato (0 a 2)
  gato_cy = 0           -- Cursor Y en el tablero del gato (0 a 2)
  gato_turno = 1        -- 1: Usuario, 2: Ranita IA
  gato_estado = ""      -- "", "juzgando", "gana_user", "gana_ranita", "empate"
  gato_cooldown_ia = 0  -- Retardo de frames para que la IA "piense" y no juegue instantáneo
  
  -- CONFIGURACIÓN DEL SCROLL "ACERCA DE"
  textos_acercade = {
    "calculator xtree force",
    "version: "..id_version,
    "------------------------",
    "desarrollador:",
    "martstartiv",
    "en conjunto con:",
    "la inteligencia artificial",
    "------------------------",
    "sobre la aplicacion:",
    "consola matematica de",
    "alta precision bignum",
    "disenada para romper las",
    "limitaciones nativas",
    "graficas de pico-8.",
    "------------------------",
    "funcionalidades pro:",
    "- bignum multinivel (+-*/)",
    "- algebra avanzada (^, mod)",
    "- trigonometria nativa",
    "- 5 temas cyberpunk",
    "- bignum logs y exp",
    "------------------------",
    "atajos de botones:",
    "b + arriba : modo sci",
    "b + der    : cambia tema",
    "b + izq    : acerca de",
    "b + abajo  : historial",
    "a + der    : clear total",
    "------------------------",
    "gracias por usar",
    "xtree force software!"
  }
  
  -- Variables de posición del Scroll
  scroll_y_inicio = 120 
  scroll_y = scroll_y_inicio
  scroll_velocidad = 0.4 

  -- [MEJORA AUDIO DEFINITIVA] - CONTROL DE SONIDO DE INTERFAZ (Default: Apagado)
  sonido_activo = false
  
  function tocar_sfx(id)
    if sonido_activo then sfx(id) end
  end

end
-- =========================================================
-- CALCULATOR XTREE FORCE [v0.11]
-- PARTE 2: LÓGICA DE ACTUALIZACIÓN, COMBOS Y REFRESH DE HORA
-- =========================================================

function _update60()
  ranita_anim = (ranita_anim + 1) % 60
  
  -- actualizar tiempos de la ranita (añadir al inicio de _update60)
  cronometro_beso = cronometro_beso + 1
  if cronometro_beso >= tiempo_proximo_beso then
    cronometro_beso = 0
    estado_beso = 90 -- el beso y el corazón durarán 90 frames en pantalla (1.5 segundos)
    -- calcular aleatorio para el próximo beso (entre 2 y 3 minutos: 7200 a 10800 frames)
    tiempo_proximo_beso = 7200 + flr(rnd(3600))
  end
  if estado_beso > 0 then estado_beso = estado_beso - 1 end

  -- 2. CAPTURA Y AISLAMIENTO DE LOS MODOS DE JUEGO
  if modo_actual == 4 then
    actualizar_cinematica_beso()
    return
  elseif modo_actual == 5 then
    actualizar_logica_gato()
    return
  elseif modo_actual == 6 then 
    actualizar_logica_naves() 
    return
  elseif modo_actual == 7 then 
    actualizar_cinematica_beso_naves() 
    return
  elseif modo_actual == 8 then 
    actualizar_logica_snake() 
    return
  elseif modo_actual == 9 then 
    actualizar_cinematica_beso_snake() 
    return
  elseif modo_actual == 10 then 
    actualizar_logica_catch() 
    return
  elseif modo_actual == 11 then 
    actualizar_cinematica_beso_catch() 
    return
  elseif modo_actual == 12 then 
    actualizar_logica_tetris() 
    return
  elseif modo_actual == 13 then 
    actualizar_cinematica_beso_tetris() 
    return
  end

  
  if delay_historial > 0 then 
    delay_historial = delay_historial - 1 
    -- El escudo SOLO detiene el código si YA salimos a la calculadora (modo 0 o 1)
    -- Si estamos dentro del historial (modo 3), no se activa y nos deja salir libremente
    if modo_actual == 0 or modo_actual == 1 then
      return
    end
  end
  
  -- LECTURA HORARIA EXTRAÍDA DE LA APP DE UTILERÍA
  local hrs = stat(93) or 0
  local mnts = stat(94) or 0
  local segs = stat(95) or 0
  
  local sh = tostr(hrs) if #sh < 2 then sh = "0"..sh end
  local sm = tostr(mnts) if #sm < 2 then sm = "0"..sm end
  local ss = tostr(segs) if #ss < 2 then ss = "0"..ss end
  str_reloj = sh..":"..sm..":"..ss
  
  -- COMBO AUDIO: A (4) + FLECHA ARRIBA (2) -> Activar/Desactivar Sonido Global
  if btn(4) and btnp(2) and modo_actual != 2 and modo_actual != 3 and modo_actual != 4 and modo_actual != 5 then
    sonido_activo = not sonido_activo
    if sonido_activo then sfx(2) end -- Llama al nativo directo solo para este aviso
    return
  end
  
  -- COMBO 1: B (5) + FLECHA ARRIBA (2) -> Alternar modo Científico / Estándar (Filtrado)
  if btn(5) and btnp(2) and modo_actual != 2 and modo_actual != 3 then
    modo_actual = (modo_actual == 0) and 1 or 0
    cx = 0 cy = 0 limpiar_pantalla = true
    sfx(0)
    return
  end

  -- COMBO 2: B (5) + FLECHA DERECHA (1) -> Cambiar Tema de Color y Auto-guardar
  if btn(5) and btnp(1) then
    if modo_actual != 2 and modo_actual != 3 then
      idx_tema = idx_tema + 1
      if idx_tema > #temas then idx_tema = 1 end
      dset(0, idx_tema)
      sfx(1)
    end
    return
  end

  -- COMBO 3: A (4) + FLECHA DERECHA (1) -> Clear All Rápido
  if btn(4) and btnp(1) and not btn(5) then
    if modo_actual != 2 and modo_actual != 3 then
      v_pantalla = "0" v_historial = "" n1 = 0 n2 = 0 op = ""
      tiene_punto = false limpiar_pantalla = false
      sfx(2)
    end
    return
  end

  -- COMBO 4: B (5) + FLECHA IZQUIERDA (0) -> Activar/Desactivar Acerca De con Scroll
  if btn(5) and btnp(0) then
    if modo_actual != 3 then
      if modo_actual != 2 then
        modo_actual = 2
        scroll_y = scroll_y_inicio 
      else
        modo_actual = 0
      end
      sfx(0)
    end
    return
  end

  -- COMBO 5: B (5) + FLECHA ABAJO (3) -> Abrir Gestor de Historial (Activa bloqueo temporal de B)
  if btn(5) and btnp(3) then
    if modo_actual == 0 or modo_actual == 1 then
      modo_actual = 3
      hist_idx = 1
      bloqueo_b = true -- Fuerza al sistema a esperar que sueltes B antes de procesar cancelaciones
      delay_historial = 10
      sfx(0)
    end
    return
  end

  -- CONTROL DEL MODO ACERCA DE (SCROLL AUTOMÁTICO)
  if modo_actual == 2 then
    scroll_y = scroll_y - scroll_velocidad
    local limite_final = 10 - (#textos_acercade * 9)
    if scroll_y < limite_final then modo_actual = 0 sfx(1) end
    if btnp(4) then modo_actual = 0 sfx(1) end
    return 
  end

  -- GESTIÓN DE ACTUALIZACIÓN DE LA INTERFAZ DE HISTORIAL
  if modo_actual == 3 then
    actualizar_interfaz_historial()
    return
  end

  -- NAVEGACIÓN ESTÁNDAR POR LAS TECLAS MATEMÁTICAS
  if btnp(0) then cx = (cx - 1) % max_cx end 
  if btnp(1) then cx = (cx + 1) % max_cx end 
  if btnp(2) then cy = (cy - 1) % max_cy end 
  if btnp(3) then cy = (cy + 1) % max_cy end 
  
  -- SELECCIÓN CON BOTÓN A (4) - CONTROL DE PRESIÓN ÚNICA ESTRICTA
  if btn(4) then
    if not bloqueo_a and not btn(5) then
      bloqueo_a = true 
      local idx = cy * max_cx + cx + 1
      if modo_actual == 0 then
        if pad_estandar[idx] then procesar_entrada(pad_estandar[idx]) end
      elseif modo_actual == 1 then
        if pad_cientifico[idx] then procesar_entrada(pad_cientifico[idx]) end
      end
    end
  else
    bloqueo_a = false 
  end
end
-- =========================================================
-- CALCULATOR XTREE FORCE [v0.11]
-- PARTE 3: LÓGICA DE NAVEGACIÓN Y PROCESAMIENTO DEL HISTORIAL
-- =========================================================

function actualizar_interfaz_historial()
  -- 1. PRIORIDAD ABSOLUTA DE SALIDA CON FLECHA DERECHA (1)
  -- Se evalúa antes que cualquier otra cosa para garantizar que NUNCA te quedes atrapado
  if btnp(1) then
    modo_actual = 0
    delay_historial = 12 -- Activa el escudo protector en la calculadora
    bloqueo_b = false    -- Resetea cualquier cerrojo de B
    sfx(0)
    return
  end

  -- 2. DETECCIÓN PRIORITARIA DEL COMBO DE BORRADO (B + Arriba)
  if btn(5) and btn(2) then
    hist_lista = {}
    hist_total = 0
    
    -- evaluar penalización por borrado rápido
    if reg_desde_borrado < 10 then
      borrados_seguidos = borrados_seguidos + 1
    else
      borrados_seguidos = 1
    end
    
    -- si se borra 3 veces seguidas sin superar 10 registros
    if borrados_seguidos >= 3 then
      ops_totales = -10 -- <-- cambiamos de -1 a -10
      borrados_seguidos = 0
    else
      ops_totales = 0
    end
    
    reg_desde_borrado = 0 -- resetea el contador para el próximo ciclo
    
    dset(1, ops_totales) -- Guarda el estado de la ranita en el archivo
    dset(2, 0)           -- Guarda el total de historial en cero
    
    -- Limpia las 60 ranuras de registros con ceros para vaciar el archivo físico
    for i=3, 63 do
      dset(i, 0)
    end
    
    -- Conserva la configuración de tu tema intacta en la ranura 0
    dset(0, idx_tema)
    
    hist_idx = 1
    hist_scroll = 0
    bloqueo_b = true 
    delay_historial = 5
    sfx(2)
    return
  end

  -- 3. Liberar el cerrojo del botón B únicamente cuando el usuario suelta el botón físicamente
  if bloqueo_b then
    if not btn(5) then bloqueo_b = false end
    return -- Omite lecturas de navegación/carga este frame para proteger la interfaz
  end

  -- 4. Navegación Vertical entre los elementos con cálculo de scroll automático
  if #hist_lista > 0 then
    if btnp(2) and not btn(5) then -- Flecha Arriba (Solo si no mantienes B)
      hist_idx = hist_idx - 1
      if hist_idx < 1 then 
        hist_idx = #hist_lista 
        hist_scroll = max(0, #hist_lista - 5)
      elseif hist_idx < hist_scroll + 1 then
        hist_scroll = hist_idx - 1
      end
      sfx(3)
      return
    end
    if btnp(3) then -- Flecha Abajo
      hist_idx = hist_idx + 1
      if hist_idx > #hist_lista then 
        hist_idx = 1 
        hist_scroll = 0
      elseif hist_idx > hist_scroll + 5 then
        hist_scroll = hist_idx - 5
      end
      sfx(3)
      return
    end

    -- CONFIRMAR OPERACIÓN: Ejecución directa con Botón A (4) solo (Carga Segura)
    if btnp(4) and not btn(5) then
      v_pantalla = hist_lista[hist_idx]
      v_historial = "" 
      
      tiene_punto = false
      for i=1, #v_pantalla do
        if sub(v_pantalla, i, i) == "." then tiene_punto = true end
      end
      
      limpiar_pantalla = true 
      modo_actual = 0
      delay_historial = 12 -- Activa el escudo protector en la calculadora
      sfx(2)
      return
    end
  end
end

function registrar_en_historial(str_resultado)
  local n_val = tonum(str_resultado) or 0
  extrude_historial(str_resultado, n_val)
  
  ops_totales = ops_totales + 1

  -- Sistema Central de Desbloqueo de Minijuegos por Hitos de Registro
  if ops_totales == 400 then
    modo_actual = 4       -- Cinemática Gato
    ani_gato_frames = 0   estado_beso = 120     
  elseif ops_totales == 520 then
    modo_actual = 7       -- Cinemática Naves
    ani_gato_frames = 0   estado_beso = 120     
  elseif ops_totales == 630 then
    modo_actual = 9       -- Cinemática Snake
    ani_gato_frames = 0   estado_beso = 120
  elseif ops_totales == 790 then
    modo_actual = 11      -- Cinemática Catch
    ani_gato_frames = 0   estado_beso = 120
  elseif ops_totales == 980 then
    modo_actual = 13      -- Cinemática Tetris
    ani_gato_frames = 0   estado_beso = 120
  end
  
  if ops_totales == 0 and borrados_seguidos >= 2 then
    borrados_seguidos = 0 
  end
  
  reg_desde_borrado = reg_desde_borrado + 1
  dset(1, ops_totales) 
end


function extrude_historial(s_val, n_val)
  add(hist_lista, s_val, 1)
  if #hist_lista > 30 then
    del(hist_lista, hist_lista[#hist_lista])
  end
  hist_total = #hist_lista
  guardar_memoria_fisica() 
end

function guardar_memoria_fisica()
  dset(0, idx_tema)
  dset(1, ops_totales)
  dset(2, hist_total)
  
  -- Almacenamiento directo por multiplicación de precisión
  for i=1, min(#hist_lista, 30) do
    local str = hist_lista[i]
    local base_registro = 3 + (i - 1) * 2
    
    local val_num = tonum(str) or 0
    
    -- Separamos el signo para proteger el bit de peso en procesadores MIPS
    local signo_control = (val_num < 0) and -99 or 99
    local val_absoluto = abs(val_num)
    
    dset(base_registro, val_absoluto)   -- Guarda el número completo con decimales reales nativos
    dset(base_registro + 1, signo_control) -- Guarda el signo y activa la bandera de lectura segura
  end
end



-- =========================================================
-- CALCULATOR XTREE FORCE [v0.11]
-- PARTE 4: MOTOR GRÁFICO AISLADO Y MÓDULO RENDER
-- =========================================================

function _draw()
  clip()
  
  local c_fondo   = temas[idx_tema][1]
  local c_display = temas[idx_tema][2]
  local c_txt_dis = temas[idx_tema][3]
  local c_btn_bse = temas[idx_tema][4]
  local c_btn_txt = temas[idx_tema][5]

  -- [MEJORA GATO] - INTERCEPTOR GRÁFICO PARA EL MINIJUEGO
  if modo_actual == 4 then
    render_cinematica_beso_central(c_fondo)
    return
  elseif modo_actual == 5 then
    render_pantalla_gato(c_fondo, c_display, c_txt_dis, c_btn_bse, c_btn_txt)
    return
  end

  -- Juego de Naves 
  if modo_actual == 6 then
    render_pantalla_naves(c_fondo, c_display, c_txt_dis, c_btn_bse, c_btn_txt)
    return
  elseif modo_actual == 7 then
    render_cinematica_beso_central_naves(c_fondo)
    return
  end

  -- Juego de Xtree Snake 
  if modo_actual == 8 then
    render_pantalla_snake(c_fondo, c_display, c_txt_dis, c_btn_bse, c_btn_txt)
    return
  elseif modo_actual == 9 then
    render_cinematica_beso_central_snake(c_fondo)
    return
  end

  -- Juego de Catch 
  if modo_actual == 10 then
    render_pantalla_catch(c_fondo, c_display, c_txt_dis, c_btn_bse, c_btn_txt)
    return
  elseif modo_actual == 11 then
    render_cinematica_beso_central_catch(c_fondo)
    return
  end

  -- Juego de Mini Tetris 
  if modo_actual == 12 then
    render_pantalla_tetris(c_fondo, c_display, c_txt_dis, c_btn_bse, c_btn_txt)
    return
  elseif modo_actual == 13 then
    render_cinematica_beso_central_tetris(c_fondo)
    return
  end
  

  -- AISLAMIENTO TOTAL 1: Modo Acerca de
  if modo_actual == 2 then
    cls(0) rect(0, 0, 127, 127, 7) clip(4, 12, 120, 96)
    for idx, linea in ipairs(textos_acercade) do
      local linea_y = flr(scroll_y + (idx - 1) * 9)
      if linea_y >= 0 and linea_y <= 120 then
        local col_linea = 7
        if sub(linea, 1, 1) == "-" then col_linea = 5
        elseif idx == 1 or idx == 4 or idx == 6 or idx == 9 or idx == 16 or idx == 23 then col_linea = 10
        elseif idx == 5 or idx == 7 then col_linea = 11
        end
        local lx = 64 - (#linea * 4) / 2
        print(linea, lx, linea_y, col_linea)
      end
    end
    clip()
    rectfill(1, 114, 126, 126, 0) line(1, 113, 126, 113, 6)
    local c_sal = (ranita_anim < 30) and 5 or 7
    print("presiona (a) para saltar", 16, 117, c_sal)
    render_ranita_xtree(ranita_x, ranita_y)
    return 
  end

  -- AISLAMIENTO TOTAL 2: Pantalla de Historial Adaptativa al Tema (Con Scroll Dinámico)
  if modo_actual == 3 then
    cls(c_fondo)
    
    rectfill(0, 0, 127, 13, c_display)
    line(0, 13, 127, 13, c_btn_txt)
    print("historial de calculos", 18, 4, c_txt_dis)
    
    rectfill(4, 18, 123, 98, c_display)
    rect(4, 18, 123, 98, c_btn_bse)
    
    if #hist_lista == 0 then
      print("historial vacio", 32, 54, c_btn_txt)
    else
      -- Renderiza solo los elementos visibles basados en la ventana de scroll (máximo 5)
      for i = hist_scroll + 1, min(#hist_lista, hist_scroll + 5) do
        local renglon = i - hist_scroll
        local ly = 22 + (renglon - 1) * 15
        if i == hist_idx then
          rectfill(6, ly - 2, 121, ly + 8, c_btn_bse)
          print("-> "..hist_lista[i], 10, ly, c_btn_txt)
        else
          print("   "..hist_lista[i], 10, ly, c_txt_dis)
        end
      end
    end
    
    rectfill(0, 102, 127, 127, 0)
    line(0, 102, 127, 102, 6)
    print("\x8b\x91:elije (\x94):volver", 4, 106, 7)
    print("pulsar A:cargar | Pulsar b+arr:borrar", 4, 115, 5)
    print("ops:"..ops_totales, 94, 106, 10)
    
    -- Forzar renderizado de la ranita en las coordenadas correctas del marco inferior
    render_ranita_xtree(ranita_x, ranita_y)
    return
  end

  -- RENDERIZADO NORMAL DE LA CALCULADORA (Modos 0 y 1)
  cls(c_fondo)
  
  -- Header Superior
  rectfill(0, 0, 127, 7, 0)
  print(id_nombre.." "..id_version, 4, 1, 7)

  -- [MEJORA AUDIO] Indica visualmente si el sonido está activo en el Top Bar
  if sonido_activo then
    print("\xbe", 84, 1, 11) -- Nota musical verde si está encendido
  else
    print("\xbe", 84, 1, 5)  -- Nota musical gris oscuro si está apagado
  end
  
  print(str_reloj, 94, 1, 5)
  line(0, 7, 127, 7, 6)
  
  -- Display Numérico Principal
  rectfill(4, 11, 123, 31, c_display)
  rect(3, 10, 124, 32, 7)
  
  if v_historial != "" then
    local x_hist = 120 - (#v_historial * 4)
    if x_hist < 8 then x_hist = 8 end
    print(v_historial, x_hist, 13, 5)
  end
  
  local x_dis = 120 - (#v_pantalla * 4)
  if x_dis < 8 then x_dis = 8 end
  
  poke(0x5f58, 0x11) 
  print(v_pantalla, x_dis, 20, c_txt_dis)
  poke(0x5f58, 0x00) 
  
  local txt_modo = "MODO: ESTANDAR"
  if modo_actual == 1 then txt_modo = "MODO: CIENTIFICO" end
  print(txt_modo, 5, 35, 6)
  
  -- nombre del tema en la esquina inferior izquierda (con color de alto contraste)
  if nombres_temas[idx_tema] then
    -- si el color de fondo es blanco o muy claro (como el tema 5), usamos texto negro (0), si no, blanco (7)
    local col_nombre_tema = (c_fondo == 15 or c_fondo == 7) and 0 or 7
    print("tema: "..nombres_temas[idx_tema], 4, 118, col_nombre_tema)
  end
  
  
  -- Renderizado de Botoneras Base
  local botonera_activa = (modo_actual == 1) and pad_cientifico or pad_estandar
  local inicio_x, inicio_y = 4, 43
  local b_ancho, b_alto, espacio = 22, 12, 2
  
  for i, btn_data in ipairs(botonera_activa) do
    local txt = btn_data[1]
    local tipo = btn_data[2]
    local grid_x = (i - 1) % max_cx
    local grid_y = flr((i - 1) / max_cx)
    local bx = inicio_x + grid_x * (b_ancho + espacio)
    local by = inicio_y + grid_y * (b_alto + espacio)
    
    if grid_x == cx and grid_y == cy then
      rectfill(bx, by, bx + b_ancho, by + b_alto, 10) 
      rect(bx, by, bx + b_ancho, by + b_alto, 7)
      local tx = bx + (b_ancho - (#txt * 4)) / 2 + 1
      print(txt, tx, by + 4, 0)
    else
      local color_cuerpo = c_btn_bse
      if tipo == 1 then color_cuerpo = 4   
      elseif tipo == 2 then color_cuerpo = 8 
      elseif tipo == 3 then color_cuerpo = 3 
      end
      rectfill(bx, by, bx + b_ancho, by + b_alto, color_cuerpo)
      rect(bx, by, bx + b_ancho, by + b_alto, 5)
      local tx = bx + (b_ancho - (#txt * 4)) / 2 + 1
      print(txt, tx, by + 4, c_btn_txt)
    end
  end
  
  render_ranita_xtree(ranita_x, ranita_y)
end
-- =========================================================
-- CALCULATOR XTREE FORCE [v0.11]
-- PARTE 5: CONTROL EMOCIONAL Y DIBUJO DE LA MASCOTA
-- =========================================================

function render_ranita_xtree(x, y)
  -- FPS mejorados: oscilación senoidal suave (renderizado orgánico de alta fluidez)
  local offset_y = flr(sin(ranita_anim / 60) * 1.8)
  local ry = y + offset_y
  
  local color_cuerpo = 11 
  local color_borde = 3   
  local color_boca = 8    
  
  -- adaptaciones de color basadas en tus temas anteriores
  local color_adaptativo = temas[idx_tema][3]
  if ops_totales >= 150 then
    color_cuerpo = color_adaptativo
    color_borde = temas[idx_tema][4] 
  end
  
  -- 1. DIBUJO BASE DEL CUERPO
  rectfill(x, ry + 2, x + 10, ry + 10, color_borde)    
  rectfill(x + 1, ry + 3, x + 9, ry + 10, color_cuerpo) 
  
  -- 2. MOTOR DINÁMICO DE EMOCIONES (DIBUJO DE OJOS Y ACCESORIOS)
  if ops_totales < 0 then
    -- ESTADO: TRISTE (Ojos caídos llorosos y sin brillo)
    rectfill(x, ry + 1, x + 2, ry + 2, color_borde)
    rectfill(x + 8, ry + 1, x + 10, ry + 2, color_borde)
    pset(x + 1, ry + 2, 12) pset(x + 9, ry + 2, 12) -- Lágrima/Brillo tenue azulado
    
  elseif estado_beso > 0 then
    -- ESTADO: TIRADOR DE BESOS (Ojos felices cerrados en arco de amor "^ ^")
    pset(x, ry + 2, color_borde) pset(x + 2, ry + 2, color_borde) pset(x + 1, ry + 1, color_borde)
    pset(x + 8, ry + 2, color_borde) pset(x + 10, ry + 2, color_borde) pset(x + 9, ry + 1, color_borde)
    
    -- Efecto de corazón flotante (Se eleva con el tiempo de la animación)
    local cor_x = x - 6 - flr(estado_beso / 15) % 4
    local cor_y = ry - 4 + flr(estado_beso / 8)
    if cor_y > ry - 14 then
      -- Mini corazón de 3x3 píxeles (Rojo escarlata)
      pset(cor_x + 1, cor_y, 8) pset(cor_x, cor_y + 1, 8) 
      pset(cor_x + 2, cor_y + 1, 8) pset(cor_x + 1, cor_y + 2, 8)
    end
    
  elseif ops_totales >= 250 then
    -- ESTADO: LENTES DE SOL (Estilo Hacker Cyberpunk / Pro)
    rectfill(x - 1, ry + 1, x + 4, ry + 3, 0) -- Lente izquierdo
    rectfill(x + 6, ry + 1, x + 11, ry + 3, 0) -- Lente derecho
    line(x + 3, ry + 1, x + 7, ry + 1, 0)      -- Puente de las gafas
    pset(x, ry + 2, 7) pset(x + 7, ry + 2, 7)  -- Reflejo blanco en las gafas
    
  elseif ops_totales >= 100 and ops_totales < 150 then
    -- ESTADO: GUIÑO DE OJO (Ojo izquierdo normal, derecho guiñando "-")
    rectfill(x, ry, x + 2, ry + 2, color_borde)
    rectfill(x + 1, ry + 1, x + 2, ry + 2, 7) pset(x + 1, ry + 2, 0) -- Izquierdo normal
    line(x + 8, ry + 2, x + 10, ry + 2, color_borde)                 -- Derecho cerrado
    
  else
    -- ESTADO: NORMAL / ANIMADO / ENÉRGICO (Ojos estándar abiertos)
    rectfill(x, ry, x + 2, ry + 2, color_borde)
    rectfill(x + 8, ry, x + 10, ry + 2, color_borde)
    rectfill(x + 1, ry + 1, x + 2, ry + 2, 7)  
    rectfill(x + 8, ry + 1, x + 9, ry + 2, 7)
    pset(x + 1, ry + 2, 0) pset(x + 9, ry + 2, 0)
  end
  
    -- 3. GESTIÓN DINÁMICA DE LA BOCA Y EXPRESIÓN COMPLEMENTARIA
  if ops_totales < 0 then
    -- Boca triste (Arco invertido hacia abajo)
    pset(x + 3, ry + 8, color_boca)
    rectfill(x + 4, ry + 7, x + 6, ry + 7, color_boca)
    pset(x + 7, ry + 8, color_boca)
    
  elseif estado_beso > 0 then
    -- Boca de beso ("Chu" / Corazón pequeño pegado a la boca)
    rectfill(x + 4, ry + 7, x + 5, ry + 7, 8)
    pset(x + 3, ry + 7, 7) -- Brillo del beso
    
  elseif ops_totales >= 150 then
    -- Estado Enérgico: Sonrisa gigante abierta mostrando felicidad extrema
    rectfill(x + 3, ry + 6, x + 7, ry + 8, color_borde)
    rectfill(x + 4, ry + 7, x + 6, ry + 8, 7) -- Dientes / Interior de la boca
    
  elseif ops_totales >= 30 and ops_totales < 150 then
    -- Estado Animado: Sonrisa estándar alegre
    pset(x + 3, ry + 7, color_boca)
    rectfill(x + 4, ry + 8, x + 6, ry + 8, color_boca)
    pset(x + 7, ry + 7, color_boca)
    
  else
    -- Estado Base: Línea de expresión neutral
    rectfill(x + 3, ry + 6, x + 7, ry + 7, 8)
  end
end


-- =========================================================
-- CALCULATOR XTREE FORCE [v0.11]
-- PARTE 6: PROCESADOR MATEMÁTICO Y PARSEO DE ENTRADA (REPARADO)
-- =========================================================

function procesar_entrada(btn_data)
  local txt = btn_data[1]  
  local tipo = btn_data[2] 
  tocar_sfx(3) -- [CAMBIO SEGURO] Reemplaza el viejo sfx(3) por la función puente

  if txt == "C" then
    v_pantalla = "0" v_historial = "" n1 = 0 n2 = 0 op = ""
    tiene_punto = false limpiar_pantalla = false
    return
  -----------
  elseif txt == "DEL" then
    if #v_pantalla > 1 then
      if sub(v_pantalla, #v_pantalla) == "." then tiene_punto = false end
      v_pantalla = sub(v_pantalla, 1, #v_pantalla - 1)
    else
      v_pantalla = "0"
    end
    return
  -----------
  elseif txt == "RET" then
    modo_actual = 0 cx = 0 cy = 0
    return
  -----------
  elseif txt == "+/-" then
    if v_pantalla != "0" and v_pantalla != "error" then
      if sub(v_pantalla, 1, 1) == "-" then v_pantalla = sub(v_pantalla, 2) else v_pantalla = "-"..v_pantalla end
    end
    return
  -----------
  elseif txt == "." then
    if not tiene_punto then v_pantalla = v_pantalla.."."; tiene_punto = true end
    return
  -----------
  elseif txt == "M+" then
    memoria = memoria + (tonum(v_pantalla) or 0)
    return
  end

  -- GESTIÓN DE NÚMEROS
  if tipo == 0 then
    local digito = txt
    if txt == "PI" then digito = tostr(3.1416)
    elseif txt == "E" then digito = tostr(2.7182) end
    
    if limpiar_pantalla or v_pantalla == "0" or v_pantalla == "error" then
      v_pantalla = digito
      limpiar_pantalla = false 
    else
      if #v_pantalla < 10 then v_pantalla = v_pantalla..digito end
    end
    return
  end

  -- OPERADORES BINARIOS BÁSICOS
  if tipo == 1 then
    n1 = tonum(v_pantalla) or 0
    op = txt
    v_historial = tostr(n1).." "..op
    limpiar_pantalla = true
    tiene_punto = false
    return
  end

  -- PROCESAMIENTO DEL BOTÓN IGUAL
  if txt == "=" then
    if op == "" then return end
    n2 = tonum(v_pantalla) or 0
    local res = 0
    
    if op == "+" then res = n1 + n2
    elseif op == "-" then res = n1 - n2
    elseif op == "*" then res = n1 * n2
    elseif op == "/" then 
      if n2 == 0 then v_pantalla = "error" op = "" return else res = n1 / n2 end
    elseif op == "^" then res = n1 ^ n2
    elseif op == "MOD" then res = n1 % n2 end
    
    v_historial = tostr(n1)..op..tostr(n2).."="
    v_pantalla = ajustar_resultado(res)
    
    if v_pantalla != "error" then
      registrar_en_historial(v_pantalla)
    end
    
    op = ""
    n1 = res
    limpiar_pantalla = true
    return
  end

  -- OPERACIONES CIENTÍFICAS
  if tipo == 3 then
    local val = tonum(v_pantalla) or 0
    local res = 0
    v_historial = txt.."("..tostr(val)..")"
    
    if txt == "^" or txt == "MOD" then
      n1 = tonum(v_pantalla) or 0
      op = txt
      v_historial = tostr(n1).." "..op
      limpiar_pantalla = true
      tiene_punto = false
      modo_actual = 0 
      return
    end

    if txt == "SIN" then res = sin(val / 360) 
    elseif txt == "COS" then res = cos(val / 360)
    elseif txt == "TAN" then 
      local c = cos(val / 360)
      if c == 0 then v_pantalla = "error" return else res = sin(val / 360) / c end
    -- PARSEO SEGURO DE FUNCIONES AUSENTES EN API PICO-8 NATIVA
    elseif txt == "ASN" then 
      if val < -1 or val > 1 then v_pantalla = "error" return end
      res = atan2(sqrt(1 - val * val), val) * 360
    elseif txt == "ACS" then 
      if val < -1 or val > 1 then v_pantalla = "error" return end
      res = atan2(val, sqrt(1 - val * val)) * 360
    elseif txt == "ATN" then res = atan2(1, val) * 360
    elseif txt == "PI2" then res = 3.1416 * 3.1416
    elseif txt == "RND" then res = rnd(flr(val) > 0 and flr(val) or 100)
    elseif txt == "SQRT" then 
      if val < 0 then v_pantalla = "error" return else res = sqrt(val) end
    elseif txt == "LN" then 
      if val <= 0 then v_pantalla = "error" return else res = log(val) end
    elseif txt == "LOG" then 
      if val <= 0 then v_pantalla = "error" return else res = log(val) / log(10) end
    -----------------------------------------------------
    elseif txt == "EXP" then res = exp(val)
    elseif txt == "ABS" then res = abs(val)
    elseif txt == "1/X" then 
      if val == 0 then v_pantalla = "error" return else res = 1 / val end
    elseif txt == "FACT" then
      if val < 0 or val > 12 then v_pantalla = "error" return end
      res = 1
      for i = 1, flr(val) do res = res * i end
    end
    
    v_pantalla = ajustar_resultado(res)
    
    -- REGISTRO CIENTÍFICO OPTIMIZADO: Guarda directamente el resultado de interés intacto
    if v_pantalla != "error" then
      registrar_en_historial(v_pantalla)
    end
    limpiar_pantalla = true
    return
  end
end

function ajustar_resultado(valor)
  local s = tostr(valor)
  if #s > 10 then s = sub(s, 1, 10) end
  tiene_punto = false
  for i=1,#s do if sub(s,i,i) == "." then tiene_punto = true end end
  return s
end

-- [MEJORA GATO] - FUNCIÓN AISLADA PARA INICIAR EL MINIJUEGO
function iniciar_gato_ranita()
  gato_tablero = {
    {0, 0, 0},
    {0, 0, 0},
    {0, 0, 0}
  }
  gato_cx = 1 gato_cy = 1 -- El cursor empieza en el centro
  gato_turno = 1          -- Inicia el jugador humano
  gato_estado = ""
  gato_cooldown_ia = 0
  modo_actual = 5         -- Saltamos al Estado 5: Pantalla Completa del Gato
end

-- [MEJORA GATO] - LOGICA DE LA CINEMATICA DEL BESO INTERMEDIO
function actualizar_cinematica_beso()
  ani_gato_frames = ani_gato_frames + 1
  estado_beso = 90 -- Mantiene la ranita lanzando besos en el centro
  
  -- La animación central dura 120 frames (2 segundos a 60fps)
  if ani_gato_frames >= 120 then
    ops_totales = 401 -- FIJACIÓN SEGURA EN 401 PARA ROMPER EL BUCLE INFINITO
    dset(1, ops_totales)
    estado_beso = 0
    iniciar_gato_ranita() -- Lanza el minijuego de forma directa
  end
end

-- [MEJORA GATO] - CONTROL DE JUEGO Y MOVIMIENTO EN EL TABLERO DEL GATO
function actualizar_logica_gato()
  -- BOTÓN B: Permite salir del minijuego en cualquier momento y volver a la calculadora
  if btnp(5) then
    modo_actual = 0
    sfx(0)
    return
  end

  -- Si el juego ya terminó (ganó alguien o empate), cualquier pulsación de A reinicia una nueva partida
  if gato_estado != "" and gato_estado != "juzgando" then
    if btnp(4) then iniciar_gato_ranita() end
    return
  end

  -- TURNO DEL USUARIO (gato_turno == 1)
  if gato_turno == 1 then
    if btnp(0) then gato_cx = (gato_cx - 1) % 3 sfx(3) end -- Izquierda
    if btnp(1) then gato_cx = (gato_cx + 1) % 3 sfx(3) end -- Derecha
    if btnp(2) then gato_cy = (gato_cy - 1) % 3 sfx(3) end -- Arriba
    if btnp(3) then gato_cy = (gato_cy + 1) % 3 sfx(3) end -- Abajo

    -- BOTÓN A: Confirmar jugada en casilla vacía
    if btnp(4) then
      if gato_tablero[gato_cy + 1][gato_cx + 1] == 0 then
        gato_tablero[gato_cy + 1][gato_cx + 1] = 1 -- Registra la equis "X"
        sfx(2)
        gato_estado = "juzgando"
        gato_turno = 2
        gato_cooldown_ia = 30 -- La ranita esperará medio segundo antes de tirar para parecer natural
      else
        sfx(1) -- Sonido de error si intenta pulsar una casilla ocupada
      end
    end
  
  -- TURNO DE LA RANITA IA (gato_turno == 2)
  elseif gato_turno == 2 then
    if gato_estado == "juzgando" then
      evaluar_estado_gato()
      if gato_estado != "" then return end -- Si el usuario ganó con su tiro, se detiene
      gato_estado = ""
    end

    if gato_cooldown_ia > 0 then
      gato_cooldown_ia = gato_cooldown_ia - 1
    else
      ejecutar_movimiento_ia()
      gato_estado = "juzgando"
      gato_turno = 1
    end
  end
  
  -- Evaluación constante de fin de turno
  if gato_estado == "juzgando" then
    evaluar_estado_gato()
    if gato_estado == "juzgando" then gato_estado = "" end
  end
end

-- [MEJORA GATO] - INTELIGENCIA ARTIFICIAL MATEMÁTICA DE LA RANITA
function ejecutar_movimiento_ia()
  -- 1. Intentar ganar: Busca si a la ranita le falta una casilla para hacer 3 en línea
  if procesar_bloqueo_o_ataque(2) then sfx(3) return end
  
  -- 2. Intentar bloquear: Busca si al usuario le falta una casilla para ganar y lo tapa
  if procesar_bloqueo_o_ataque(1) then sfx(3) return end

  -- 3. Prioridad estratégica: Tomar el centro si está libre
  if gato_tablero[2][2] == 0 then
    gato_tablero[2][2] = 2
    sfx(3)
    return
  end

  -- 4. Movimiento de respaldo: Buscar la primera casilla vacía disponible de forma secuencial
  for y = 1, 3 do
    for x = 1, 3 do
      if gato_tablero[y][x] == 0 then
        gato_tablero[y][x] = 2
        sfx(3)
        return
      end
    end
  end
end

-- [MEJORA GATO] - REVISIÓN LOGICA DE CASILLAS PARA ATAQUE/DEFENSA DE LA IA
function procesar_bloqueo_o_ataque(id_linea)
  -- Comprobación de líneas horizontales
  for y = 1, 3 do
    local cuenta, vacio_x = 0, 0
    for x = 1, 3 do
      if gato_tablero[y][x] == id_linea then cuenta = cuenta + 1
      elseif gato_tablero[y][x] == 0 then vacio_x = x end
    end
    if cuenta == 2 and vacio_x > 0 then gato_tablero[y][vacio_x] = 2 return true end
  end

  -- Comprobación de líneas verticales
  for x = 1, 3 do
    local cuenta, vacio_y = 0, 0
    for y = 1, 3 do
      if gato_tablero[y][x] == id_linea then cuenta = cuenta + 1
      elseif gato_tablero[y][x] == 0 then vacio_y = y end
    end
    if cuenta == 2 and vacio_y > 0 then gato_tablero[vacio_y][x] = 2 return true end
  end

  -- Diagonal principal (\)
  local c_d1, v_d1 = 0, 0
  for i = 1, 3 do
    if gato_tablero[i][i] == id_linea then c_d1 = c_d1 + 1
    elseif gato_tablero[i][i] == 0 then v_d1 = i end
  end
  if c_d1 == 2 and v_d1 > 0 then gato_tablero[v_d1][v_d1] = 2 return true end

  -- Diagonal inversa (/)
  local c_d2, v_d2 = 0, 0
  for i = 1, 3 do
    if gato_tablero[i][4 - i] == id_linea then c_d2 = c_d2 + 1
    elseif gato_tablero[i][4 - i] == 0 then v_d2 = i end
  end
  if c_d2 == 2 and v_d2 > 0 then gato_tablero[v_d2][4 - v_d2] = 2 return true end

  return false
end

-- [MEJORA GATO] - ARBITRO DEL JUEGO: DETECTA VICTORIAS O EMPATES
function evaluar_estado_gato()
  -- Verificar filas y columnas simultáneamente
  for i = 1, 3 do
    if gato_tablero[i][1] != 0 and gato_tablero[i][1] == gato_tablero[i][2] and gato_tablero[i][1] == gato_tablero[i][3] then
      gato_estado = (gato_tablero[i][1] == 1) and "gana_user" or "gana_ranita"
      return
    end
    if gato_tablero[1][i] != 0 and gato_tablero[1][i] == gato_tablero[2][i] and gato_tablero[1][i] == gato_tablero[3][i] then
      gato_estado = (gato_tablero[1][i] == 1) and "gana_user" or "gana_ranita"
      return
    end
  end

  -- Verificar diagonales
  if gato_tablero[1][1] != 0 and gato_tablero[1][1] == gato_tablero[2][2] and gato_tablero[1][1] == gato_tablero[3][3] then
    gato_estado = (gato_tablero[1][1] == 1) and "gana_user" or "gana_ranita"
    return
  end
  if gato_tablero[1][3] != 0 and gato_tablero[1][3] == gato_tablero[2][2] and gato_tablero[1][3] == gato_tablero[3][1] then
    gato_estado = (gato_tablero[1][3] == 1) and "gana_user" or "gana_ranita"
    return
  end

  -- Si no hay ganador, verificar si el tablero se llenó por completo (Empate)
  local llenas = 0
  for y = 1, 3 do
    for x = 1, 3 do
      if gato_tablero[y][x] != 0 then llenas = llenas + 1 end
    end
  end
  if llenas == 9 then gato_estado = "empate" end
end

-- [MEJORA GATO] - DIBUJO DE LA RANITA GIGANTE LANZANDO UN BESO (CENTRO DE PANTALLA)
function render_cinematica_beso_central(c_fondo)
  cls(c_fondo)
  
  -- Dibujamos un marco decorativo de felicitaciones
  rect(2, 2, 125, 125, 10)
  rectfill(4, 4, 123, 14, 0)
  print("recompensa xtree!", 32, 7, 7)
  
  -- Escalamos la posición de la ranita a casi la mitad de la resolución (Centro)
  local rx = 58
  local ry = 54 + flr(sin(ranita_anim / 30) * 2) -- Oscilación un poco más rápida para denotar emoción
  
  -- Renderizamos la ranita usando el motor emocional que ya programaste en la Parte 5
  -- Al estar en un frame intermedio, estado_beso > 0 pintará los ojos felices y la boca de beso
  render_ranita_xtree(rx, ry)
  
  -- Mensaje emergente para el usuario
  print("gracias por usar", 32, 94, 7)
  print("la calculadora! <3", 28, 103, 11)
end

-- [MEJORA GATO] - DIBUJO DE LA INTERFAZ COMPLETA DEL GATO ADAPTADA AL TEMA
function render_pantalla_gato(c_fondo, c_display, c_txt_dis, c_btn_bse, c_btn_txt)
  cls(c_fondo)
  
  -- 1. Encabezado del Minijuego
  rectfill(0, 0, 127, 13, c_display)
  line(0, 13, 127, 13, c_btn_txt)
  print("ranita gato ia", 38, 4, c_txt_dis)
  
  -- Indicador de Turno o Estado de Fin de Juego
  if gato_estado == "gana_user" then
    print("¡ganaste tu!", 40, 18, 11)
  elseif gato_estado == "gana_ranita" then
    print("ganó la ranita", 36, 18, 8)
  elseif gato_estado == "empate" then
    print("¡empate!", 48, 18, 5)
  else
    if gato_turno == 1 then
      print("tu turno (x)", 42, 18, c_btn_txt)
    else
      print("pensando...", 44, 18, 6)
    end
  end

  -- 2. Renderizado de las Líneas del Tablero ($3\times3$)
  local ox, oy = 34, 32  -- Coordenadas de origen del tablero
  local cs = 20          -- Tamaño de cada casilla (20x20 píxeles)
  
  -- Líneas de la cuadrícula usando el color de base del botón
  line(ox + cs, oy, ox + cs, oy + cs * 3, c_btn_bse)
  line(ox + cs * 2, oy, ox + cs * 2, oy + cs * 3, c_btn_bse)
  line(ox, oy + cs, ox + cs * 3, oy + cs, c_btn_bse)
  line(ox, oy + cs * 2, ox + cs * 3, oy + cs * 2, c_btn_bse)

  -- 3. Dibujo de las Jugadas (X y O) y el Cursor de Selección
  for y = 0, 2 do
    for x = 0, 2 do
      local bx = ox + x * cs
      local by = oy + y * cs
      local casilla = gato_tablero[y + 1][x + 1]
      
      -- Dibujar cursor parpadeante si es el turno del usuario sobre esa casilla
      if x == gato_cx and y == gato_cy and gato_turno == 1 and gato_estado == "" then
        if ranita_anim % 20 < 10 then
          rect(bx + 2, by + 2, bx + cs - 2, by + cs - 2, 10)
        end
      end
      
      -- Renderizar las figuras
      if casilla == 1 then
        -- Dibujar Equis (X) en color de texto del display
        line(bx + 5, by + 5, bx + cs - 5, by + cs - 5, c_txt_dis)
        line(bx + cs - 5, by + 5, bx + 5, by + cs - 5, c_txt_dis)
      elseif casilla == 2 then
        -- Dibujar Círculo (O) en color adaptativo de la ranita (Color 11)
        rect(bx + 5, by + 5, bx + cs - 5, by + cs - 5, 11)
      end
    end
  end

  -- 4. Barra de Estado Inferior y Controles
  rectfill(0, 100, 127, 127, 0)
  line(0, 100, 127, 100, 6)
  
  if gato_estado != "" and gato_estado != "juzgando" then
    local c_p = (ranita_anim < 30) and 11 or 7
    print("pulsar a: jugar de nuevo", 16, 105, c_p)
    print("pulsar b: regresar a calc", 14, 115, 5)
  else
    print("\x8b\x91\x94\x83:moverse  (a):confirmar", 4, 105, 7)
    print("pulsar b: salir a la calc", 14, 115, 5)
  end

  -- Pintamos a la ranita en la esquina del menú inferior manteniendo su estado emocional actual
  render_ranita_xtree(114, 114)
end

-- =========================================================
-- CALCULATOR XTREE FORCE [v0.11]
-- PARTE 7: MINIJUEGO DE NAVES ENCAPSULADO (MIPS-SAFE)
-- =========================================================

function iniciar_naves_ranita()
  -- Reciclamos el tablero para almacenar los objetos flotantes:
  -- gato_tablero[1] = Nave del jugador { x_pantalla, velocidad, 0 }
  -- gato_tablero[2] = Datos del disparo { x, y, activo(0 o 1) }
  -- gato_tablero[3] = Datos del enemigo/objeto { x, y, tamaño }
  gato_tablero = {
    {64, 2, 0},   -- Nave centrada en X=64
    {0, 0, 0},    -- Disparo inactivo
    {34 + flr(rnd(50)), 32, 2} -- Objeto inicial con tamaño base 2
  }
  gato_cx = 0     -- Usamos gato_cx como el Score (Puntaje actual)
  gato_estado = "" -- "", "gana_user", "muerto"
  modo_actual = 6 -- Activamos la pantalla del juego de naves
end

function actualizar_cinematica_beso_naves()
  ani_gato_frames = ani_gato_frames + 1
  estado_beso = 90
  if ani_gato_frames >= 120 then
    ops_totales = 521 -- Rompe el bucle para no repetirse
    dset(1, ops_totales)
    estado_beso = 0
    iniciar_naves_ranita()
  end
end

function actualizar_logica_naves()
  -- BOTÓN B: Salida segura instantánea
  if btnp(5) then modo_actual = 0 sfx(0) return end

  -- Reiniciar si terminó la partida
  if gato_estado != "" then
    if btnp(4) then iniciar_naves_ranita() end
    return
  end

  -- 1. Movimiento de la Nave (Límites fijos del cuadro central: X entre 36 y 88)
  if btn(0) and gato_tablero[1][1] > 36 then gato_tablero[1][1] = gato_tablero[1][1] - gato_tablero[1][2] end
  if btn(1) and gato_tablero[1][1] < 88 then gato_tablero[1][1] = gato_tablero[1][1] + gato_tablero[1][2] end

  -- 2. Botón A: Disparar (Solo si no hay un disparo activo en pantalla)
  if btnp(4) and gato_tablero[2][3] == 0 then
    gato_tablero[2][1] = gato_tablero[1][1] + 2 -- Centrar bala en la nave
    gato_tablero[2][2] = 88                      -- Eje Y inicial (justo arriba de la nave)
    gato_tablero[2][3] = 1                      -- Activar bala
    tocar_sfx(2)
  end

  -- 3. Física del Disparo
  if gato_tablero[2][3] == 1 then
    gato_tablero[2][2] = gato_tablero[2][2] - 3 -- Sube la bala
    if gato_tablero[2][2] < 32 then gato_tablero[2][3] = 0 end -- Desaparece en el borde superior del cuadro
  end

  -- 4. Física del Objeto que Cae
  gato_tablero[3][2] = gato_tablero[3][2] + 0.6 -- El objeto cae de forma fija y constante
  
  -- Colisión de la Bala con el Objeto
  if gato_tablero[2][3] == 1 then
    local dist_x = abs(gato_tablero[2][1] - gato_tablero[3][1])
    local dist_y = abs(gato_tablero[2][2] - gato_tablero[3][2])
    -- Si impacta considerando el tamaño dinámico del objeto
    if dist_x < (gato_tablero[3][3] + 2) and dist_y < (gato_tablero[3][3] + 2) then
      gato_tablero[2][3] = 0 -- Destruye la bala
      gato_cx = gato_cx + 50  -- Suma 50 puntos
      tocar_sfx(3)
      
      -- Condición de Victoria: 900 puntos alcanzados
      if gato_cx >= 900 then
        gato_estado = "gana_user"
        return
      end
      
      -- Respawn del enemigo: reaparece arriba con más tamaño (Crece el peligro)
      gato_tablero[3][1] = 36 + flr(rnd(48))
      gato_tablero[3][2] = 32
      gato_tablero[3][3] = min(gato_tablero[3][3] + 1, 7) -- Crece el objeto hasta un máximo de 7 píxeles
    end
  end

  -- Colisión del Objeto con la Nave o el Suelo
  if gato_tablero[3][2] >= 88 then
    local col_nave = abs(gato_tablero[3][1] - gato_tablero[1][1])
    if col_nave < (gato_tablero[3][3] + 3) then
      gato_estado = "muerto" -- Chocó contra la nave, pierdes
      tocar_sfx(1)
    else
      -- Si llega abajo sin tocarte, se auto-destruye y reaparece arriba
      gato_tablero[3][1] = 36 + flr(rnd(48))
      gato_tablero[3][2] = 32
    end
  end
end

function render_cinematica_beso_central_naves(c_fondo)
  cls(c_fondo)
  rect(2, 2, 125, 125, 11)
  rectfill(4, 4, 123, 14, 0)
  print("¡reto espacial!", 34, 7, 7)
  render_ranita_xtree(58, 54 + flr(sin(ranita_anim / 30) * 2))
  print("gracias por calcular", 24, 94, 7)
  print("¿listo para volar? <3", 22, 103, 10)
end

function render_pantalla_naves(c_fondo, c_display, c_txt_dis, c_btn_bse, c_btn_txt)
  cls(c_fondo)
  
  -- Encabezado
  rectfill(0, 0, 127, 13, c_display)
  line(0, 13, 127, 13, c_btn_txt)
  print("ranita space force", 28, 4, c_txt_dis)
  
  -- Marcador de Estado
  if gato_estado == "gana_user" then
    print("¡900 pts! ganaste", 32, 18, 11)
  elseif gato_estado == "muerto" then
    print("nave destruida", 36, 18, 8)
  else
    print("score: "..gato_cx.." / 900", 30, 18, c_btn_txt)
  end

  -- Cuadro de Juego central (Idéntico en tamaño y posición al del Gato)
  local ox, oy = 34, 32
  rectfill(ox, oy, ox + 60, oy + 60, c_display)
  rect(ox, oy, ox + 60, oy + 60, c_btn_bse)

  -- Renderizar la Bala (Puntito parpadeante o de color contrastante)
  if gato_tablero[2][3] == 1 then
    rectfill(gato_tablero[2][1], gato_tablero[2][2], gato_tablero[2][1] + 1, gato_tablero[2][2] + 2, 10)
  end

  -- Renderizar el Objeto / Asteroide (Círculo relleno que crece de tamaño)
  local obs_x = gato_tablero[3][1]
  local obs_y = gato_tablero[3][2]
  local obs_r = gato_tablero[3][3]
  rectfill(obs_x - obs_r, obs_y - obs_r, obs_x + obs_r, obs_y + obs_r, 8)

  -- Renderizar la Nave del Jugador (Mini triángulo estilizado)
  local nx = gato_tablero[1][1]
  line(nx, 90, nx + 4, 90, c_btn_txt)
  line(nx, 90, nx + 2, 86, c_btn_txt)
  line(nx + 4, 90, nx + 2, 86, c_btn_txt)

  -- Barra de Controles Inferior
  rectfill(0, 100, 127, 127, 0)
  line(0, 100, 127, 100, 6)
  
  if gato_estado != "" then
    local c_p = (ranita_anim % 20 < 10) and 10 or 7
    print("pulsar a: reintentar", 24, 105, c_p)
    print("pulsar b: salir a calc", 18, 115, 5)
  else
    print("\x8b\x91:mover  (a):disparar", 14, 105, 7)
    print("pulsar b: salir a la calc", 14, 115, 5)
  end

  render_ranita_xtree(114, 114)
end

-- =========================================================
-- CALCULATOR XTREE FORCE [v0.09]
-- PARTE 7: SECUENCIA DE MINIJUEGOS AISLADOS (BLOQUE 1 de 3)
-- MÓDULO EXCLUSIVO: XTREE SNAKE (VÍBORA) - 630 CÁLCULOS
-- =========================================================

function iniciar_snake_ranita()
  -- gato_tablero almacena la serpiente como una lista de coordenadas empaquetadas (x + y*256)
  -- gato_tablero = cabeza, gato_tablero = manzana {x, y}, gato_tablero = dirección {dx, dy}
  gato_tablero = {}
  for i=1,30 do gato_tablero[i] = 0 end -- Limpieza de buffer de cuerpo
  gato_tablero = 8 + 8 * 256 -- Posición inicial en rejilla 15x15 interna
  gato_tablero = {4 + flr(rnd(7)), 4 + flr(rnd(7))} -- Manzana inicial
  gato_tablero = {1, 0} -- Dirección inicial: Derecha
  gato_cx = 2 -- Largo de la serpiente (Score)
  gato_cy = 0 -- Temporizador de frames para control de velocidad constante
  gato_estado = ""
  modo_actual = 8
end

function actualizar_cinematica_beso_snake()
  ani_gato_frames = ani_gato_frames + 1 
  estado_beso = 90
  if ani_gato_frames >= 120 then 
    ops_totales = 631 
    dset(1, ops_totales) 
    estado_beso = 0 
    iniciar_snake_ranita() 
  end
end

function actualizar_logica_snake()
  if btnp(5) then modo_actual = 0 sfx(0) return end
  if gato_estado != "" then if btnp(4) then iniciar_snake_ranita() end return end

  -- Captura de dirección (Evita girar en 180 grados sobre sí misma)
  local dir = gato_tablero
  if btnp(0) and dir == 0 then gato_tablero = {-1, 0}
  elseif btnp(1) and dir == 0 then gato_tablero = {1, 0}
  elseif btnp(2) and dir == 0 then gato_tablero = {0, -1}
  elseif btnp(3) and dir == 0 then gato_tablero = {0, 1} end

  -- Control de velocidad (MIPS-Safe: se mueve cada 7 frames)
  gato_cy = gato_cy + 1
  if gato_cy < 7 then return else gato_cy = 0 end

  -- Mover cuerpo
  for i = gato_cx, 2, -1 do gato_tablero[i] = gato_tablero[i-1] end

  -- Mover cabeza
  local cab_x = gato_tablero % 256
  local cab_y = flr(gato_tablero / 256)
  cab_x = cab_x + gato_tablero
  cab_y = cab_y + gato_tablero

  -- Colisión de bordes o morderse a sí misma (Límite rejilla 0 a 14)
  if cab_x < 0 or cab_x > 14 or cab_y < 0 or cab_y > 14 then gato_estado = "muerto" tocar_sfx(1) return end
  for i = 2, gato_cx do
    if gato_tablero[i] == (cab_x + cab_y * 256) then gato_estado = "muerto" tocar_sfx(1) return end
  end

  gato_tablero = cab_x + cab_y * 256

  -- Colisión con Manzana
  local mz = gato_tablero
  if cab_x == mz and cab_y == mz then
    gato_cx = min(gato_cx + 1, 30)
    tocar_sfx(2)
    if gato_cx >= 15 then gato_estado = "gana_user" return end -- Gana al llegar a largo 15
    gato_tablero = {flr(rnd(14)), flr(rnd(14))}
  end
end

function render_cinematica_beso_central_snake(c_fondo)
  cls(c_fondo) rect(2, 2, 125, 125, 10) rectfill(4, 4, 123, 14, 0)
  print("¡reto reptil!", 40, 7, 7) render_ranita_xtree(58, 54 + flr(sin(ranita_anim / 30) * 2))
  print("has despertado a la", 26, 94, 7) print("vibora xtree! <3", 32, 103, 11)
end

function render_pantalla_snake(c_fondo, c_display, c_txt_dis, c_btn_bse, c_btn_txt)
  cls(c_fondo) rectfill(0, 0, 127, 13, c_display) line(0, 13, 127, 13, c_btn_txt)
  print("xtree snake arcade", 28, 4, c_txt_dis)
  if gato_estado == "gana_user" then print("¡completado! pro", 34, 18, 11)
  elseif gato_estado == "muerto" then print("juego terminado", 34, 18, 8)
  else print("largo: "..gato_cx.." / 15", 36, 18, c_btn_txt) end
  local ox, oy = 34, 32 rectfill(ox, oy, ox + 60, oy + 60, c_display) rect(ox, oy, ox + 60, oy + 60, c_btn_bse)
  
  -- Dibujar Manzana
  rectfill(ox + gato_tablero*4, oy + gato_tablero*4, ox + gato_tablero*4 + 3, oy + gato_tablero*4 + 3, 8)
  
  -- Dibujar Serpiente
  for i=1, gato_cx do
    if gato_tablero[i] != 0 then
      local sx = ox + (gato_tablero[i] % 256) * 4
      local sy = oy + flr(gato_tablero[i] / 256) * 4
      rectfill(sx, sy, sx + 3, sy + 3, i == 1 and 11 or 3)
    end
  end
  rectfill(0, 100, 127, 127, 0) line(0, 100, 127, 100, 6)
  print(gato_estado != "" and "a: reiniciar | b: calculadora" or "cruceta: girar | b: salir", 8, 108, 7)
  render_ranita_xtree(114, 114)
end

-- =========================================================
-- CALCULATOR XTREE FORCE [v0.09]
-- PARTE 8: SECUENCIA DE MINIJUEGOS AISLADOS (BLOQUE 2 de 3)
-- MÓDULO EXCLUSIVO: FROGGY CATCH (ATRAPASUEÑOS) - 790 CÁLCULOS
-- =========================================================

function iniciar_catch_ranita()
  -- gato_tablero = Cesta/Jugador {x, 0, 0}
  -- gato_tablero = Objeto cayendo {x, y, velocidad}
  gato_tablero = { {64, 0, 0}, {38 + flr(rnd(40)), 32, 1} }
  gato_cx = 0 -- Puntuación acumulada
  gato_estado = ""
  modo_actual = 10
end

function actualizar_cinematica_beso_catch()
  ani_gato_frames = ani_gato_frames + 1 
  estado_beso = 90
  if ani_gato_frames >= 120 then 
    ops_totales = 791 
    dset(1, ops_totales) 
    estado_beso = 0 
    iniciar_catch_ranita() 
  end
end

function actualizar_logica_catch()
  if btnp(5) then modo_actual = 0 sfx(0) return end
  if gato_estado != "" then if btnp(4) then iniciar_catch_ranita() end return end

  -- Mover cesta (Límites fijos de pantalla central: 34 a 82)
  if btn(0) and gato_tablero > 34 then gato_tablero = gato_tablero - 2 end
  if btn(1) and gato_tablero < 82 then gato_tablero = gato_tablero + 2 end

  -- Caída constante del objeto corazón
  gato_tablero = gato_tablero + gato_tablero
  
  -- Colisión con el suelo (Y >= 86) o captura exitosa
  if gato_tablero >= 86 then
    if abs(gato_tablero - gato_tablero) < 8 then
      gato_cx = gato_cx + 100
      tocar_sfx(2)
      if gato_cx >= 900 then gato_estado = "gana_user" return end
      
      -- Reaparición con incremento leve de velocidad progresiva (MIPS-Safe)
      gato_tablero = { 36 + flr(rnd(44)), 32, min(gato_tablero + 0.3, 3) }
    else
      gato_estado = "muerto" 
      tocar_sfx(1)
    end
  end
end

function render_cinematica_beso_central_catch(c_fondo)
  cls(c_fondo) rect(2, 2, 125, 125, 14) rectfill(4, 4, 123, 14, 0)
  print("¡colector de amor!", 30, 7, 7) render_ranita_xtree(58, 54 + flr(sin(ranita_anim / 30) * 2))
  print("atrapa los corazones", 24, 94, 7) print("de la ranita! <3", 32, 103, 10)
end

function render_pantalla_catch(c_fondo, c_display, c_txt_dis, c_btn_bse, c_btn_txt)
  cls(c_fondo) rectfill(0, 0, 127, 13, c_display) line(0, 13, 127, 13, c_btn_txt)
  print("froggy catch pro", 30, 4, c_txt_dis)
  
  if gato_estado == "gana_user" then print("¡atrapado! victoria", 30, 18, 11)
  elseif gato_estado == "muerto" then print("se cayó el corazon", 30, 18, 8)
  else print("puntos: "..gato_cx.." / 900", 28, 18, c_btn_txt) end
  
  local ox, oy = 34, 32 rectfill(ox, oy, ox + 60, oy + 60, c_display) rect(ox, oy, ox + 60, oy + 60, c_btn_bse)
  
  -- Dibujar corazón cayendo en el display central
  if gato_estado == "" then 
    pset(gato_tablero, gato_tablero, 8) 
    pset(gato_tablero + 1, gato_tablero, 8) 
    pset(gato_tablero, gato_tablero + 1, 8) 
  end
  
  -- Dibujar cesta recolectora del jugador
  rectfill(gato_tablero, 88, gato_tablero + 10, 90, 11)
  
  rectfill(0, 100, 127, 127, 0) line(0, 100, 127, 100, 6)
  print(gato_estado != "" and "a: jugar de nuevo" or "\x8b\x91: mover cesta", 16, 108, 7)
  render_ranita_xtree(114, 114)
end

-- =========================================================
-- CALCULATOR XTREE FORCE [v0.09]
-- PARTE 9: SECUENCIA DE MINIJUEGOS AISLADOS (BLOQUE 3 de 3)
-- MÓDULO EXCLUSIVO: MINI TETRIS MASTER - 980 CÁLCULOS
-- =========================================================

function iniciar_tetris_ranita()
  -- gato_tablero contendrá las 10 líneas de la matriz física comprimida
  gato_tablero = {}
  for i=1,10 do gato_tablero[i] = 0 end
  gato_cx = 4 -- Pieza activa X
  gato_cy = 0 -- Pieza activa Y
  gato_estado = ""
  memoria = 0   -- Usamos la variable nativa 'memoria' como el score de líneas limpiadas
  delay_historial = 0 -- Reloj interno de caída libre
  modo_actual = 12
end

function actualizar_cinematica_beso_tetris()
  ani_gato_frames = ani_gato_frames + 1 
  estado_beso = 90
  if ani_gato_frames >= 120 then 
    ops_totales = 981 
    dset(1, ops_totales) 
    estado_beso = 0 
    iniciar_tetris_ranita() 
  end
end

function actualizar_logica_tetris()
  if btnp(5) then modo_actual = 0 sfx(0) return end
  if gato_estado != "" then if btnp(4) then iniciar_tetris_ranita() end return end

  -- Control lateral de la pieza cuadrada (Rejilla de 6x10 bloques de 10x6px)
  if btnp(0) and gato_cx > 0 then gato_cx = gato_cx - 1 sfx(3) end
  if btnp(1) and gato_cx < 5 then gato_cx = gato_cx + 1 sfx(3) end

  delay_historial = delay_historial + 1
  if delay_historial >= 15 or btn(3) then -- Caída automática o forzada con Flecha Abajo
    delay_historial = 0
    
    -- Checar colisión con bloques consolidados abajo o fondo
    local sig_y = gato_cy + 1
    local bloqueado = false
    if sig_y > 9 then bloqueado = true
    else
      -- Comprobamos máscaras de bits binarias de la rejilla para colisión estricta MIPS
      if (gato_tablero[sig_y + 1] & (1 << gato_cx)) != 0 then bloqueado = true end
    end

    if bloqueado then
      -- Consolidar la pieza activa dentro de la matriz
      gato_tablero[gato_cy + 1] = gato_tablero[gato_cy + 1] | (1 << gato_cx)
      tocar_sfx(2)

      -- Chequeo estricto de Game Over (Si se consolida en la línea superior 0)
      if gato_cy == 0 then gato_estado = "muerto" tocar_sfx(1) return end

      -- Revisar líneas completas (Todos los 6 bits encendidos = 63 en binario)
      for l = 1, 10 do
        if gato_tablero[l] == 63 then
          memoria = memoria + 1
          tocar_sfx(3)
          if memoria >= 5 then gato_estado = "gana_user" return end -- Gana al limpiar 5 líneas
          -- Desplazar líneas superiores hacia abajo
          for d = l, 2, -1 do gato_tablero[d] = gato_tablero[d-1] end
          gato_tablero = 0
        end
      end
      
      -- Respawn de una nueva pieza arriba
      gato_cx = 3 gato_cy = 0
    else
      gato_cy = sig_y
    end
  end
end

function render_cinematica_beso_central_tetris(c_fondo)
  cls(c_fondo) rect(2, 2, 125, 125, 12) rectfill(4, 4, 123, 14, 0)
  print("¡bloques del olimpo!", 24, 7, 7) render_ranita_xtree(58, 54 + flr(sin(ranita_anim / 30) * 2))
  print("el gran puzzle final", 24, 94, 7) print("ha comenzado! <3", 34, 103, 11)
end

function render_pantalla_tetris(c_fondo, c_display, c_txt_dis, c_btn_bse, c_btn_txt)
  cls(c_fondo) rectfill(0, 0, 127, 13, c_display) line(0, 13, 127, 13, c_btn_txt)
  print("mini tetris master", 26, 4, c_txt_dis)
  
  if gato_estado == "gana_user" then print("¡maestro del orden!", 28, 18, 11)
  elseif gato_estado == "muerto" then print("desbordamiento de bloques", 16, 18, 8)
  else print("lineas: "..memoria.." / 5", 36, 18, c_btn_txt) end
  
  local ox, oy = 34, 32 rectfill(ox, oy, ox + 60, oy + 60, c_display) rect(ox, oy, ox + 60, oy + 60, c_btn_bse)
  
  -- Renderizar rejilla consolidada (6 columnas x 10 filas)
  for y = 0, 9 do
    for x = 0, 5 do
      if (gato_tablero[y + 1] & (1 << x)) != 0 then
        rectfill(ox + x*10, oy + y*6, ox + x*10 + 9, oy + y*6 + 5, 4)
        rect(ox + x*10, oy + y*6, ox + x*10 + 9, oy + y*6 + 5, 5)
      end
    end
  end
  
  -- Renderizar bloque cayendo activo
  if gato_estado == "" then
    rectfill(ox + gato_cx*10, oy + gato_cy*6, ox + gato_cx*10 + 9, oy + gato_cy*6 + 5, 10)
    rect(ox + gato_cx*10, oy + gato_cy*6, ox + gato_cx*10 + 9, oy + gato_cy*6 + 5, 7)
  end
  
  rectfill(0, 100, 127, 127, 0) line(0, 100, 127, 100, 6)
  print("\x8b\x91: mover | \x83: bajar rapido", 14, 108, 7)
  render_ranita_xtree(114, 114)
end
