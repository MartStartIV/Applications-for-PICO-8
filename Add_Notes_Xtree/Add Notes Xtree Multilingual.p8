pico-8 cartridge // http://pico-8.com
version 43
__lua__
-- Codigo creado y llevado a cabo por MartStartIV encojunto con la IA
-- Licencia utilizada: GPL-3.0 license

-- =========================================================
-- PROYECTO: ADD NOTES XTREE ULTRA-COMPATIBLE [v0.16]
-- PARTE 1 DE 4: NÚCLEO DE INICIALIZACIÓN Y CONTROL DE FLUX
-- =========================================================

function _init()
  id_nombre = "ADD NOTES XTREE"
  id_version = "V0.16"
  
  -- MÁQUINA DE ESTADOS COMPATIBLE CON MIPS
  -- 0 = selector de idioma
  -- 1 = selector de perfil de sexo
  -- 2 = menú principal de notas
  -- 3 = teclado virtual completo
  -- 4 = visor de notas multilínea
  -- 5 = pantalla "acerca de" con créditos
  modo_actual = 0 
  
  -- Diccionario de caracteres básico para evitar sobrecarga en memoria
  comp_dict = {
    " ","a","b","c","d","e","f","g","h","i","j","k","l","m","n","o",
    "p","q","r","s","t","u","v","w","x","y","z",".",",","\xf1","-","?",
    "!","1","2","3","4","5","6","7","8","9","0","+","*","/","=","%",
    "[","]","(",")","{","}","@",":","#","$","&","_",";"
  }
  
  lista_idiomas = {"1. espanol", "2. english", "3. polski", "4. russian", "5. portugues", "6. italiano", "7. francais", "8. nihongo (jp)", "9. zhongwen (cn)", "10. hangugeo (kr)", "11. turkce (tr)"}
  nombres_temas_notas = {"matrix", "neon mid", "cyber", "ocean", "magma", "forest", "steel"}
  
  textos_sistema = {
    {"elije idioma:", "perfil sexo:", "hombre", "mujer", "no aplica", "notas creadas:", "crear nota?", "ver", "editar", "borrar", "vacio", "caracteres:", "guardar", "salir", "acerca de"},
    {"select lang:", "gender profile:", "male", "female", "n/a", "notes created:", "create note?", "view", "edit", "delete", "empty", "chars:", "save", "exit", "about"},
    {"wybierz jezyk:", "profil plci:", "mezczyzna", "kobieta", "n/a", "notatki:", "utworzyc?", "pokaz", "edytuj", "usun", "pusty", "znaki:", "zapisz", "wyjdz", "o programie"},
    {"vibor yazika:", "profil pola:", "muzhchina", "zhenshina", "n/a", "zametki:", "sozdat?", "smotret", "pravka", "udalit", "pusto", "simvoli:", "shranit", "vihod", "o prg"},
    {"escolha idioma:", "perfil sexo:", "homem", "mulher", "n/a", "notas:", "criar nota?", "ver", "editar", "excluir", "vazio", "caracteres:", "salvar", "sair", "sobre"},
    {"scegli lingua:", "profilo sesso:", "uomo", "donna", "n/a", "note:", "crea nota?", "vedi", "modifica", "elimina", "vuoto", "caratteri:", "salva", "esci", "info"},
    {"choisir langue:", "profil sexe:", "homme", "femme", "n/a", "notes:", "creer note?", "voir", "modifier", "effacer", "vide", "caracteres:", "garder", "sortir", "a propos"},
    {"gengo sentaku:", "seibetsu:", "dansei", "josei", "sonota", "memo suu:", "sakusei?", "miru", "henshuu", "sakujo", "kara", "moji suu:", "hozon", "modoru", "jouhou"},
    {"xuanze yuyan:", "xingbie:", "nanxing", "nvxing", "wuxiao", "biji shu:", "xinjian?", "chakan", "bianji", "shanchu", "kong", "zifu shu:", "baocun", "tuichu", "guanyu"},
    {"eoneo seontaek:", "seongbyeol:", "namseong", "yeoseong", "gita", "memo su:", "saengseong?", "bogi", "pyeonjip", "sakje", "bieo isseum", "geulja su:", "jeojang", "nagagi", "jeongbo"},
    {"dil secin:", "cinsiyet:", "erkek", "kadin", "yok", "notlar:", "not olustur?", "gor", "duzenle", "sil", "bos", "karakter:", "kaydet", "cikis", "hakkinda"}
  }

  -- Configuración de usuario por defecto
  idioma_actual = 1
  perfil_sexo = 3 -- 1=hombre, 2=mujer, 3=no aplica
  idx_tema = 1
  
  -- Controladores de listas y menús
  cursor_idioma = 1
  cursor_perfil = 1
  cursor_menu = 1
  visor_scroll_y = 0
  
  -- Memoria dinámica de notas
  lista_notas = {}      
  total_notas_permitidas = 10
  nota_seleccionada_idx = nil
  texto_nota_buffer = ""
  cursor_texto_pos = 1

  -- Variables para el scroll automático de créditos
  creditos_y = 128
  creditos_velocidad = 0.4
  creditos_max_scroll = 0

  -- Paletas de color optimizadas por perfil (Fondo, Display, Texto, Botón, Texto Botón)
  temas_hombre = { {0, 1, 10, 5, 7}, {1, 0, 11, 2, 7}, {0, 5, 14, 1, 7}, {0, 2, 12, 4, 7}, {0, 8, 14, 2, 8}, {13, 1, 10, 12, 7}, {1, 2, 7, 8, 15} }
  temas_mujer = { {2, 14, 8, 9, 7}, {4, 15, 14, 13, 7}, {15, 14, 8, 9, 7}, {2, 13, 7, 14, 2}, {0, 4, 15, 14, 7}, {1, 5, 6, 2, 14}, {15, 7, 2, 14, 0} }
  temas_naplica = { {0, 4, 5, 6, 7}, {3, 11, 3, 1, 11}, {0, 12, 7, 13, 12}, {0, 9, 10, 4, 9}, {15, 4, 14, 0, 7}, {5, 0, 9, 1, 10}, {1, 0, 7, 2, 15} }

  -- Variables de la mascota virtual animada
  ranita_x = 114
  ranita_y = 114
  ranita_anim = 0
  cronometro_emocion = 0
  estado_emocional = 1 
  aviso_texto = ""
  aviso_timer = 0
  codigos_idioma = {"es", "en", "pl", "ru", "pt", "it", "fr", "jp", "cn", "kr", "tr"}
  
  str_reloj = "00:00:00"
  
  -- Cerrojo de seguridad asíncrono para el hardware
  boot_cargado = false

  -- =========================================================
  -- EXTENSIÓN CONFIGURACIONES ADICIONALES [PARTE 1]
  -- =========================================================
  config_abierta = false   -- controla si la ventana flotante está activa
  config_cursor = 1        -- 1=zoom, 2=cambio idioma, 3=motivación, 4=borrado total
  config_zoom = 0          -- 0 = letra normal, 1 = letra ampliada
  config_motivacion = 0    -- 0 = desactivado, 1 = activado
  confirma_borrado = false -- escudo preventivo si/no por defecto en no

  -- banco de frases motivacionales ordenadas por idioma activo
  frases_motivacion = {
    "eres el mejor!",       -- 1. es
    "you are the best!",    -- 2. en
    "jestes najlepszy!",    -- 3. pl
    "ty luchshiy!",         -- 4. ru
    "voce e o melhor!",     -- 5. pt
    "sei il migliore!",     -- 6. it
    "tu es le meilleur!",   -- 7. fr
    "anata wa saikou!",     -- 8. jp
    "ni shi zui bang de!",  -- 9. cn
    "dangsin-i 최고!",     -- 10. kr
    "sen en iyisisin!"      -- 11. tr
  }
  frase_actual_idx = 1
  frase_timer = 0
  -- control de columna para la opcion 0 (1 = idioma, 2 = herramienta)
  columna_menu_cero = 1

  -- =========================================================
  -- EXTENSIÓN MAPEO Y TESTEO DE BOTONES [SEGURA PARA PICANTE8]
  -- =========================================================
  sub_btn_abierta = false      -- controla si la subventana de botones está activa
  sub_btn_cursor = 1         -- 1 = selector tecla abc/123, 2 = aplicar, 3 = rechazar
  btn_teclado_modo = 0       -- 0 = L1/R1 (default), 1 = L1 (p2_b4), 2 = R1 (p2_b5), 3 = Select (p2_b2)
  btn_teclado_temp = 0       -- copia temporal mientras se edita antes de aplicar/rechazar
  ultimo_btn_reg = "ninguno" -- reporte técnico del último botón presionado
  ultimo_btn_col = 5         -- color dinámico del indicador técnico
  
  -- =========================================================
  -- EXTENSIÓN AUTOCOMPLETADO LIGERO POR IDIOMA [BAJO CONSUMO]
  -- =========================================================
  config_autocomp = 0        -- 0 = off (default), 1 = on
  sugerencia_actual = ""     -- fragmento restante sugerido
  config_alm_plus = 0        -- 0 = clásico (default), 1 = almacenamiento extra plus (5x)
  aviso_plus_abierto = false -- controla la ventana emergente de confirmación
  aviso_plus_cursor = 2      -- 1 = aceptar, 2 = cancelar (por seguridad empieza en cancelar)

  config_exp_modo = 0        -- 0 = off, 1 = cstore 12kb, 2 = printh txt, 3 = ambos
  exp_abierta = false        -- ventana emergente de funciones experimentales
  exp_cursor = 1             -- 1=test, 2=cstore 12kb, 3=export txt, 4=guardar, 5=cancelar
  exp_temp_modo = 0          -- copia temporal antes de guardar/cancelar
  exp_test_hecho = false     -- cerrojo: bloquea opciones hasta correr el test
  exp_disp_cstore = false    -- resultado del test para cstore/reload
  exp_disp_printh = false    -- resultado del test para printh

  -- Base de palabras frecuentes ultra-ampliada (240+ palabras/idioma) para autocompletado y compresion 32-bit
  dict_autocomp = {
    -- 1. Espanol (es)
    "hola como estas bien gracias saludos adios por favor perdon buenos dias tardes noches hoy manana ayer ahora luego despues antes pronto tarde temprano siempre nunca quizas tambien tampoco solo ademas pero porque aunque cuando donde quien cual cuanto todo nada algo alguien nadie mucho poco mas menos muy tan cada otro mismo nuevo viejo bueno malo mejor peor grande pequeno largo corto alto bajo facil dificil rapido lento importante urgente listo feliz triste cansado enfermo libre ocupado abierto cerrado cerca lejos aqui alla dentro fuera arriba abajo adelante atras de la el en con por para que una los las del al es un mi tu su sus nos les se no si ya hay ser estar tener hacer decir ir ver dar saber querer poder poner traer llevar venir salir entrar volver llegar quedar pasar seguir empezar terminar buscar encontrar guardar borrar abrir cerrar comprar pagar vender gastar ahorrar enviar recibir llamar escribir leer estudiar trabajar jugar comer beber dormir despertar caminar correr viajar conducir limpiar cocinar arreglar ayudar cuidar esperar recordar olvidar pensar creer sentir gustar amar odiar vivir morir nota lista tarea idea cita clave codigo cuenta banco tarjeta dinero precio oferta cambio factura recibo impuesto sueldo pago deuda prestamo casa cuarto sala cocina bano patio puerta ventana llave luz agua gas internet wifi telefono celular pantalla bateria cargador cable computadora consola juego archivo foto video musica pelicula libro cuaderno lapiz papel mesa silla cama ropa zapato bolsa reloj gafas carro moto bici bus tren avion calle ciudad pais tienda mercado farmacia hospital medico escuela universidad clase examen proyecto reunion oficina jefe cliente amigo familia mama papa hermano hermana hijo hija pareja perro gato comida desayuno almuerzo cena pan leche huevo carne pollo pescado arroz fruta verdura cafe te dulce sal azucar medicamento pastilla dolor fiebre cita turno hora minuto segundo dia semana mes ano lunes martes miercoles jueves viernes sabado domingo enero febrero marzo abril mayo junio julio agosto septiembre octubre noviembre diciembre cumpleanos regalo fiesta vacaciones viaje hotel playa",
    -- 2. English (en)
    "hello hi how are you good fine thanks thank please sorry morning afternoon evening night today tomorrow yesterday now later after before soon late early always never maybe also too only besides but because although when where who which what much many some any all nothing something someone nobody more less very so each other same new old bad better worse big small long short high low easy hard fast slow important urgent ready happy sad tired sick free busy open closed near far here there inside outside up down front back the and to of a in is for on with as at by from or an be this that have has had do does did will would can could should may might must make go see get give know think take come want look use find tell ask work seem feel try leave call need become mean keep let begin help talk turn start show hear play run move like live believe hold bring happen write provide sit stand lose pay meet include continue set learn change lead understand watch follow stop create speak read allow add spend grow open walk win offer remember love consider appear buy wait serve die send expect build stay fall cut reach kill remain note list task idea meeting password code account bank card money price deal bill receipt tax salary payment debt loan house room kitchen bathroom yard door window key light water gas internet wifi phone mobile screen battery charger cable computer console game file photo video music movie book notebook pen paper table chair bed clothes shoes bag watch glasses car bike bus train plane street city country store market pharmacy hospital doctor school university class exam project office boss client friend family mom dad brother sister son daughter partner dog cat food breakfast lunch dinner bread milk egg meat chicken fish rice fruit vegetable coffee tea sugar medicine pill pain fever hour minute second day week month year monday tuesday wednesday thursday friday saturday sunday birthday gift party vacation trip hotel beach",
    -- 3. Polski (pl)
    "czesc dzien dobry wieczor jak sie masz dobrze dziekuje prosze przepraszam dzis jutro wczoraj teraz pozniej potem przed wkrotce pozno wczesnie zawsze nigdy moze tez rowniez tylko ponadto ale poniewaz chociaz kiedy gdzie kto ktory ile wszystko nic cos ktos nikt duzo malo wiecej mniej bardzo tak kazdy inny ten sam nowy stary zly lepszy gorszy duzy maly dlugi krotki wysoki niski latwy trudny szybki wolny wazny pilny gotowy szczesliwy smutny zmeczony chory wolny zajety otwarty zamkniety blisko daleko tutaj tam wewnatrz zewnatrz gora dol przod tyl i w na z do nie to ze o jak po co od za dla bez nad pod przy przez lub czy ale lecz gdy bo juz jeszcze tylko nawet bardzo mam masz ma mamy macie maja byc robic mowic isc widziec dac wiedziec chciec moc polozyc przyniesc zabrac przyjsc wyjsc wrocic dotrzec zostac minac zaczac skonczyc szukac znalezc zapisac usunac otworzyc zamknac kupic zaplacic sprzedac wydac oszczedzac wyslac odebrac zadzwonic pisac czytac uczyc sie pracowac grac jesc pic spac obudzic sie chodzic biegac podrozowac prowadzic sprzatac gotowac naprawic pomoc dbac czekac pamietac zapomniec myslec wierzyc czuc lubic kochac zyc notatka lista zadanie pomysl spotkanie haslo kod konto bank karta pieniadze cena oferta rachunek paragon podatek pensja oplata dlug pozyczka dom pokoj kuchnia lazienka drzwi okno klucz swiatlo woda gaz internet telefon ekran bateria ladowarka kabel komputer konsola gra plik zdjecie wideo muzyka film ksiazka zeszyt dlugopis papier stol krzeslo lozko ubrania buty torba zegarek okulary samochod rower autobus pociag samolot ulica miasto kraj sklep rynek apteka szpital lekarz szkola uniwersytet lekcja egzamin projekt biuro szef klient przyjaciel rodzina mama tata brat siostra syn corka pies kot jedzenie sniadanie obiad kolacja chleb mleko jajko mieso kurczak ryba ryz owoc warzywo kawa herbata cukier lek tabletka bol goraczka godzina minuta sekunda tydzien miesiac rok poniedzialek wtorek sroda czwartek piatek sobota niedziela urodziny prezent impreza wakacje hotel plaza",
    -- 4. Russian (ru)
    "privet kak dela horosho spasibo pozhaluysta izvini utro den vecher noch segodnya zavtra vchera seychas pozzhe potom ranshe skoro pozdno rano vsegda nikogda mozhet tozhe tolko krome no potomu chto hotya kogda gde kto kotoryy skolko vse nichego chtoto ktoto nikto mnogo malo bolshe menshe ochen tak kazhdyy drugoy tot zhe novyy staryy plohoy luchshe huzhe bolshoy malenkiy dlinnyy korotkiy vysokiy nizkiy legkiy trudnyy bystryy medlennyy vazhnyy srochnyy gotovyy schastlivyy grustnyy ustavshiy bolnoy svobodnyy zanyatyy otkrytyy zakrytyy blizko daleko zdes tam vnutri snaruzhi vverh vniz vpered nazad i v na s k po za iz ot dlya bez nad pod pri cherez ili li a no esli chtoby kogda uzhe eshche tolko dazhe byt imet delat govorit idti videt dat znat hotet moch polozhit prinesti zabrat priyti uyti vernutsya ostatsya nachat zakonchit iskat nayti sohranit udalit otkryt zakryt kupit zaplatit prodat tratit kopit otpravit poluchit pozvonit pisat chitat uchitsya rabotat igrat est pit spat prosnutsya hodit begat puteshestvovat vodit ubirat gotovit chinit pomoch zhdat pomnit zabyt dumat verit chuvstvovat lyubit zhit zametka spisok zadacha ideya vstrecha parol kod schet bank karta dengi tsena skidka chek nalog zarplata plata dolg kredit dom komnata kuhnya vannaya dver okno klyuch svet voda gaz internet telefon ekran batareya zaryadka kabel kompyuter konsol igra fayl foto video muzyka film kniga tetrad ruchka bumaga stol stul krovat odezhda obuv sumka chasy ochki mashina velosiped avtobus poezd samolet ulitsa gorod strana magazin rynok apteka bolnitsa vrach shkola universitet urok ekzamen proekt ofis nachalnik klient drug semya mama papa brat sestra syn doch sobaka kot eda zavtrak obed uzhin hleb moloko yaytso myaso kuritsa ryba ris frukt ovoshch kofe chay sahar lekarstvo tabletka bol temperatura chas minuta sekunda nedelya mesyats god ponedelnik vtornik sreda chetverg pyatnitsa subbota voskresenye den rozhdeniya podarok prazdnik otpusk otel plyazh",
    -- 5. Portugues (pt)
    "ola tudo bem obrigado por favor desculpa bom dia boa tarde boa noite hoje ontem amanha agora depois antes logo cedo sempre nunca talvez tambem tampoco so alem mas porque embora quando onde quem qual quanto tudo nada algo alguem ninguem muito pouco mais menos tao cada outro mesmo novo velho mau melhor pior grande pequeno longo curto alto baixo facil dificil rapido lento importante urgente pronto feliz triste cansado doente livre ocupado aberto fechado perto longe aqui ali dentro fora cima baixo frente tras de a o em com por para que uma os as do no na ao aos das dos um meu teu seu sua nos lhes se nao sim ja ha ser estar ter fazer dizer ir ver dar saber querer poder por trazer levar vir sair entrar voltar chegar ficar passar comecar terminar buscar encontrar salvar apagar abrir fechar comprar pagar vender gastar poupar enviar receber ligar escrever ler estudar trabalhar jogar comer beber dormir acordar andar correr viajar dirigir limpar cozinhar consertar ajudar cuidar esperar lembrar esquecer pensar acreditar sentir gostar amar viver morrer nota lista tarefa ideia reuniao senha codigo conta banco cartao dinheiro preco oferta fatura recibo imposto salario pagamento divida emprestimo casa quarto sala cozinha banheiro quintal porta janela chave luz agua gas internet wifi telefone celular tela bateria carregador cabo computador console jogo arquivo foto video musica filme livro caderno caneta papel mesa cadeira cama roupa sapato bolsa relogio oculos carro moto bicicleta onibus trem aviao rua cidade pais loja mercado farmacia hospital medico escola universidade aula prova projeto escritorio chefe cliente amigo familia mae pai irmao irma filho filha parceiro cachorro gato comida cafe da manha almoco jantar pao leite ovo carne frango peixe arroz fruta verdura cha doce sal acucar remedio comprimido dor febre hora minuto segundo semana mes ano segunda terca quarta quinta sexta sabado domingo aniversario presente festa ferias viagem hotel praia",
    -- 6. Italiano (it)
    "ciao buongiorno buonasera come stai bene grazie per favore scusa oggi domani ieri adesso dopo prima presto tardi sempre mai forse anche nemmeno solo inoltre ma perche sebbene quando dove chi quale quanto tutto niente qualcosa qualcuno nessuno molto poco piu meno cosi ogni altro stesso nuovo vecchio cattivo migliore peggiore grande piccolo lungo corto alto basso facile difficile veloce lento importante urgente pronto felice triste stanco malato libero occupato aperto chiuso vicino lontano qui la dentro fuori su giu avanti dietro di a da in con su per tra fra il lo la i gli le un uno una del al dal nel sul e o ma se che non si gia ce essere avere fare dire andare vedere dare sapere volere potere mettere portare prendere venire uscire entrare tornare arrivare restare passare iniziare finire cercare trovare salvare cancellare aprire chiudere comprare pagare vendere spendere risparmiare inviare ricevere chiamare scrivere leggere studiare lavorare giocare mangiare bere dormire svegliarsi camminare correre viaggiare guidare pulire cucinare riparare aiutare curare aspettare ricordare dimenticare pensare credere sentire piacere amare vivere morire nota lista compito idea riunione password codice conto banca carta soldi prezzo offerta fattura ricevuta tassa stipendio pagamento debito prestito casa stanza cucina bagno giardino porta finestra chiave luce acqua gas internet telefono schermo batteria caricatore cavo computer console gioco file foto video musica film libro quaderno penna carta tavolo sedia letto vestiti scarpe borsa orologio occhiali macchina bici autobus treno aereo strada citta paese negozio mercato farmacia ospedale medico scuola universita lezione esame progetto ufficio capo cliente amico famiglia mamma papa fratello sorella figlio figlia cane gatto cibo colazione pranzo cena pane latte uovo carne pollo pesce riso frutta verdura caffe te zucchero medicina pillola dolore febbre ora minuto secondo settimana mese anno lunedi martedi mercoledi giovedi venerdi sabato domenica compleanno regalo festa vacanza viaggio hotel spiaggia",
    -- 7. Francais (fr)
    "salut bonjour bonsoir comment ca va bien merci sil vous plait pardon aujourdhui demain hier maintenant apres avant bientot tard tot toujours jamais peut etre aussi non plus seulement en plus mais parce que bien que quand ou qui quel combien tout rien quelque chose quelquun personne beaucoup peu plus moins tres si chaque autre meme nouveau vieux mauvais meilleur pire grand petit long court haut bas facile difficile rapide lent important urgent pret heureux triste fatigue malade libre occupe ouvert ferme pres loin ici la dedans dehors haut bas devant derriere de a en dans avec pour par sur sans sous vers chez entre le la les un une des du au aux ce cette ces mon ton son notre votre leur je tu il elle nous vous ils elles ne pas oui non deja il y a etre avoir faire dire aller voir donner savoir vouloir pouvoir mettre apporter prendre venir sortir entrer revenir arriver rester passer commencer finir chercher trouver garder effacer ouvrir fermer acheter payer vendre depenser economiser envoyer recevoir appeler ecrire lire etudier travailler jouer manger boire dormir reveiller marcher courir voyager conduire nettoyer cuisiner reparer aider soigner attendre rappeler oublier penser croire sentir aimer vivre mourir note liste tache idee reunion mot de passe code compte banque carte argent prix offre facture recu impot salaire paiement dette pret maison chambre salon cuisine salle de bain porte fenetre cle lumiere eau gaz internet telephone ecran batterie chargeur cable ordinateur console jeu fichier photo video musique film livre cahier stylo papier table chaise lit vetements chaussures sac montre lunettes voiture velo bus train avion rue ville pays magasin marche pharmacie hopital medecin ecole universite cours examen projet bureau chef client ami famille maman papa frere soeur fils fille chien chat nourriture petit dejeuner dejeuner diner pain lait oeuf viande poulet poisson riz fruit legume cafe the sucre medicament pilule douleur fievre heure minute seconde semaine mois annee lundi mardi mercredi jeudi vendredi samedi dimanche anniversaire cadeau fete vacances voyage hotel plage",
    -- 8. Nihongo Romaji (jp)
    "konnichiwa ohayou konbanwa ogenki desu ka genki arigatou onegaishimasu sumimasen gomen kyou ashita kinou ima ato de mae ni sugu osoi hayai itsumo kesshite tabun mo mata dake hoka ni demo naze nara keredo itsu doko dare dore ikura subete nanimo nanika dareka daremo takusan sukoshi motto sukunaku totemo sou sorezore hoka onaji atarashii furui warui yoi warui ookii chiisai nagai mijikai takai hikui kantan muzukashii hayai osoi taisetsu kyuu junbi ureshii kanashii tsukareta byouki hima isogashii aite iru shimatte iru chikai tooi koko soko naka soto ue shita mae ushiro wa ga wo ni de to kara made yori no ka ne yo hai iie mou mada aru iru suru iu iku miru ageru shiru hoshii dekiru oku motte kuru tsurete iku kuru deru hairu kaeru tsuku nokoru sugiru hajimeru owaru sagasu mitsukeru hozon sakujo akeru shimeru kau harau uru tsukau tameru okuru uketoru denwa kaku yomu benkyou hataraku asobu taberu nomu neru okiru aruku hashiru ryokou unten souji ryouri naosu tetsudau matsu oboeru wasureru omou shinjiru kanjiru suki aishiteru ikiru memo risuto kadai aidea yakusoku pasuwaado koodo kouza ginkou kaado okane nedan seeru seikyuusho ryoushuusho zeikin kyuuryou shiharai shakkin ie heya daidokoro ofuro doa mado kagi denki mizu gasu intaanetto denwa gamen batterii juudenki keeburu pasokon geemu fairu shashin douga ongaku eiga hon nooto pen kami tsukue isu beddo fuku kutsu kaban tokei megane kuruma jitensha basu densha hikouki michi machi kuni mise ichiba yakkyoku byouin isha gakkou daigaku jugyou shiken purojekuto jimusho joushi kyakusama tomodachi kazoku okaasan otousan kyoudai musuko musume inu neko tabemono asagohan hirugohan bangohan pan gyuunyuu tamago niku toriniku sakana gohan kudamono yasai koohii ocha satou kusuri itami netsu jikan fun byou shuu getsu nen getsuyoubi kayoubi suiyoubi mokuyoubi kinyoubi doyoubi nichiyoubi tanjoubi purezento paatii yasumi hoteru umi",
    -- 9. Zhongwen Pinyin (cn)
    "nihao zaoshanghao wanshanghao ni hao ma hen hao xiexie qing duibuqi jintian mingtian zuotian xianzai yihou zhiqian mashang wan zao zongshi conglai yexu ye zhiyou lingwai danshi yinwei suiran shenmeshihou nali shei nage duoshao quanbu meiyou shenme youren meiren henduo yidian gengduo gengshao feichang zheme meige qita tongyang xin jiu huai genghao gengcha da xiao chang duan gao di rongyi kunnan kuai man zhongyao jinji zhunbei kaixin nanguo lei shengbing kongxian mang dakai guanbi jin yuan zheli nali limian waimian shangmian xiamian qianmian houmian de he zai gei wei cong dao ba bei shi you zuo shuo qu kan gei zhidao xiang neng fang dai na lai chu jin hui dao liu guo kaishi jieshu zhao zhaodao baocun shanchu mai fu mai hua shengqian fa shou dadianhua xie du xuexi gongzuo wan chi he shui qichuang zou pao lvyou kaiche dasao zuofan xiuli bangzhu zhaogu deng jide wangji xiangxin ganjue xihuan ai shenghuo biji liebiao renwu xiangfa huiyi mima daima zhanghu yinhang ka qian jiage youhui zhangdan fapiao shui gongzi zhifu zhaiwu daikuan jia fangjian chufang weishengjian men chuanghu yaoshi deng shui meiqi wangluo dianhua pingmu dianchi chongdianqi xian diannao youxiji youxi wenjian zhaopian shipin yinyue dianying shu bijiben bi zhi zhuozi yizi chuang yifu xiezi bao shoubiao yanjing qiche zixingche gongjiao huoche feiji jie chengshi guojia shangdian shichang yaodian yiyuan yisheng xuexiao daxue ke kaoshi xiangmu bangongshi laoban kehu pengyou jiaren mama baba xiongdi jiemei erzi nver gou mao shiwu zaofan wufan wanfan mianbao niunai jidan rou jirou yu mifan shuiguo shucai kafei cha tang yao tengtong fashao xiaoshi fenzhong miao zhou yue nian xingqiyi xingqier xingqisan xingqisi xingqiwu xingqiliu xingqiri shengri liwu juhui jiaqi lvcheng jiudian haitan",
    -- 10. Hangugeo Romaji (kr)
    "annyeonghaseyo annyeong jal jinaesseoyo jal jinaeyo gamsahamnida gomapseumnida butakhamnida joesonghamnida mianhaeyo oneul naeil eoje jigeum najunge jeone got neutge iljjik hangsang jeoldae ama do tto man geudaga hajiman waenyahamyeon eonje eodi nugu eoneu eolmana modu amugeotdo mueonga nugunga amudo manhi jogeum deo deol maeu geureohge gakgak dareun gateun sae oraedoen nappeun deo joheun deo nappeun keun jageun gin jjalbeun nopeun najeun swiun eoryeoun ppareun neurin jungyohan geuphan junbi haengbokhan seulpeun pigonhan apeun hangahan bappeun yeollin dathin gakkaun meon yeogi jeogi an bakk wi arae ap dwi ui wa gwa e eseo euro ro reul eul i ga neun eun do man kkeut ida itda hada malhada gada boda juda alda wonhada hal su itda nohda gajyeooda gajyeogada oda nagada deureogada doragada dochakhada namda jinada sijakhada kkeutnaeda chatda jeojanghada sakjehada yeolda datda sada jinaeda palda sseuda jeochukhada bonaeda batda jeonhwahada sseuda ikda gongbuhada ilhada nolda meokda masida jada ireonada geotda ttwida yeohaenghada unjeonhada cheongsohada yorihada gochida dopda dolboda gidarida gieokhada ijeobeorida saenggakhada mitda neukkida johahada saranghada salda memo mogrog gwaje aidea hoeui bimilbeonho kodeu gyejwa eunhaeng kadeu don gagyeok harin cheongguseo yeongsujeung segeum wolgeup gyeolje bit daechul jip bang bueok hwajangsil mun changmun yeolsoe bul mul gaseu inteonet jeonhwa hwamyeon baeteori chungjeongi keibeul keompyuteo konsol geim pail sajin bideo eumak yeonghwa chaek gongchaek pen jongi chaeksang uija chimdae ot sinbal gabang sigye angyeong jadongcha jajeongeo beoseu gicha bihaenggi geori dosi nara gage sijang yakguk byeongwon uisa hakgyo daehakgyo sueop siheom peurojekteu samusil sajang gogaek chingu gajok eomma appa hyeongje jamae adeul ttal gae goyangi eumsik achim jeomsim jeonyeok ppang uyu gyeran gogi dakgogi saengseon bap gwail yachae keopi cha seoltang yak tongjeung yeol sigan bun cho ju dal nyeon woryoil hwayoil suyoil mogyoil geumyoil toyoil iryoil saengil seonmul pati hyuga yeohaeng hotel haebyeon",
    -- 11. Turkce (tr)
    "merhaba gunaydin iyi aksamlar nasilsin iyiyim tesekkurler lutfen ozur dilerim bugun yarin dun simdi sonra once hemen gec erken her zaman asla belki de sadece ayrica ama cunku ragmen ne zaman nerede kim hangi ne kadar her sey hicbir sey bir sey birisi kimse cok az daha fazla daha az cok oyle her diger ayni yeni eski kotu daha iyi daha kotu buyuk kucuk uzun kisa yuksek alcak kolay zor hizli yavas onemli acil hazir mutlu uzgun yorgun hasta bos mesgul acik kapali yakin uzak burada orada iceride disarida yukari asagi on arka ve ile icin den dan de da bir bu su o ben sen biz siz onlar degil evet hayir zaten var olmak yapmak soylemek gitmek gormek vermek bilmek istemek edebilmek koymak getirmek goturmek gelmek cikmak girmek donmek varmak kalmak gecmek baslamak bitirmek aramak bulmak kaydetmek silmek acmak kapatmak satin almak odemek satmak harcamak biriktirmek gondermek almak yazmak okumak calismak oynamak yemek icmek uyumak uyanmak yurumek kosmak seyahat etmek surmek temizlemek pisirmek tamir etmek yardim etmek bakmak beklemek hatirlamak unutmak dusunmek inanmak hissetmek sevmek yasamak not liste gorev fikir toplanti sifre kod hesap banka kart para fiyat indirim fatura vergi maas odeme borc kredi ev oda mutfak banyo kapi pencere anahtar isik su gaz internet telefon ekran pil sarj kablo bilgisayar konsol oyun dosya fotograf video muzik film kitap defter kalem kagit masa sandalye yatak kiyafet ayakkabi canta saat gozluk araba bisiklet otobus tren ucak sokak sehir ulke magaza pazar eczane hastane doktor okul universite ders sinav proje ofis patron musteri arkadas aile anne baba kardes ogul kiz kopek kedi yemek kahvalti ogle yemegi aksam yemegi ekmek sut yumurta et tavuk balik pilav meyve sebze kahve cay seker ilac agri ates saat dakika saniye hafta ay yil pazartesi sali carsamba persembe cuma cumartesi pazar dogum gunu hediye parti tatil gezi otel plaj"
  }
end

function _update()
  -- 1. Activación de almacenamiento diferido en el Frame 1
  if not boot_cargado then
    boot_cargado = true
    local ok = pcall(function() cartdata("xtree_notes_pro") end)
    if ok then cargar_configuracion_inicial() end
  end

  if aviso_timer > 0 then aviso_timer = aviso_timer - 1 end

  -- 2. Animación base e inteligencia emocional dinámica de la mascota
  ranita_anim = (ranita_anim + 1) % 60
  cronometro_emocion = cronometro_emocion + 1
  -- Si el usuario presiona botones activos, la ranita reacciona y reinicia sueño
  if btnp(0) or btnp(1) or btnp(2) or btnp(3) or btnp(4) or btnp(5) then
    if estado_emocional == 6 then estado_emocional = 4 cronometro_emocion = 0 end
  end
  if cronometro_emocion >= 900 then 
    cronometro_emocion = 0
    -- Si hay notas creadas habilita los 7 estilos (incluyendo corona y lentes)
    local max_est = (#lista_notas > 0) and 7 or 6
    estado_emocional = 1 + flr(rnd(max_est))
  end

  -- 3. Actualizador del reloj del sistema a prueba de nulos
  local hrs = stat(93) or 0
  local mnts = stat(94) or 0
  local segs = stat(95) or 0
  local sh = tostr(hrs) if #sh < 2 then sh = "0"..sh end
  local sm = tostr(mnts) if #sm < 2 then sm = "0"..sm end
  local ss = tostr(segs) if #ss < 2 then ss = "0"..ss end
  str_reloj = sh..":"..sm..":"..ss

  -- 4. En la sección de atajos de tu _update(), sustituye este bloque específico:
  if btn(5) and btnp(0) and modo_actual >= 2 then
    if modo_actual != 5 then
      modo_previo_acercade = modo_actual
      modo_actual = 5
      creditos_y = 128 -- Reinicia el scroll abajo
      -- Ajustamos la velocidad aquí a 0.8 para que corra más rápido y fluido
      creditos_velocidad = 0.8 
      bloqueo_acercade = true -- Cierra el cerrojo de entrada
    end
    return
  end

  if btn(5) and btnp(1) and modo_actual >= 2 and modo_actual != 3 and modo_actual != 5 then
    idx_tema = idx_tema + 1
    if idx_tema > 7 then idx_tema = 1 end
    pcall(function() dset(2, idx_tema) end)
    return
  end

  -- 5. Procesador nativo de la máquina de estados con flancos discretos (btnp)
  if modo_actual == 0 then
    if btnp(2) then cursor_idioma = cursor_idioma - 1 if cursor_idioma < 1 then cursor_idioma = 11 end end
    if btnp(3) then cursor_idioma = cursor_idioma + 1 if cursor_idioma > 11 then cursor_idioma = 1 end end
    if btnp(4) then
      idioma_actual = cursor_idioma
      pcall(function() dset(0, idioma_actual) end)
      modo_actual = 1
    end
    
  elseif modo_actual == 1 then
    if btnp(2) then cursor_perfil = cursor_perfil - 1 if cursor_perfil < 1 then cursor_perfil = 3 end end
    if btnp(3) then cursor_perfil = cursor_perfil + 1 if cursor_perfil > 3 then cursor_perfil = 1 end end
    if btnp(4) then
      perfil_sexo = cursor_perfil
      pcall(function() dset(1, perfil_sexo) dset(3, 0) end)
      modo_actual = 2
      cursor_menu = 1
    end
    
  elseif modo_actual == 2 then
    if config_abierta then
      actualizar_opciones_adicionales()
    else
      actualizar_menu_principal_notas()
      
      -- despachador de frases motivacionales si está encendido
      if config_motivacion == 1 then
        frase_timer = frase_timer + 1
        if frase_timer > 300 then -- cambia de frase aproximadamente cada 10 segundos
          frase_timer = 0
          aviso_texto = frases_motivacion[idioma_actual]
          aviso_timer = 90
          estado_emocional = 4 -- la ranita se pone alegre automáticamente
          cronometro_emocion = 0
        end
      end
    end
  elseif modo_actual == 3 then
    actualizar_teclado_virtual()
  elseif modo_actual == 4 then
    actualizar_visor_nota()
  elseif modo_actual == 5 then
    if btnp(4) or btnp(5) then modo_actual = 2 end
  end
end
-- =========================================================
-- PROYECTO: ADD NOTES XTREE ULTRA-COMPATIBLE [v0.16]
-- PARTE 2 DE 4: DESPACHADOR DE COLOR Y SELECTORES INICIALES
-- =========================================================

function _draw()
  -- 1. Buscamos la matriz de color base según el perfil de sexo seleccionado
  local c_base = temas_naplica[idx_tema]
  if perfil_sexo == 1 then c_base = temas_hombre[idx_tema]
  elseif perfil_sexo == 2 then c_base = temas_mujer[idx_tema] end
  
  -- [REPARACIÓN CRÍTICA] Indexación de enteros individuales para evitar pasar tablas a las funciones nativas
  local c_fondo   = c_base[1]
  local c_display = c_base[2]
  local c_txt_dis = c_base[3]
  local c_btn_bse = c_base[4]
  local c_btn_txt = c_base[5]

  -- 2. Despachador de renderizado por estados de la aplicación
  if modo_actual == 0 then
    render_selector_idioma()
  elseif modo_actual == 1 then
    render_selector_perfil()
  elseif modo_actual == 2 then
    render_pantalla_menu_notas(c_fondo, c_display, c_txt_dis, c_btn_bse, c_btn_txt)
  elseif modo_actual == 3 then
    render_pantalla_teclado_virtual(c_fondo, c_display, c_txt_dis, c_btn_bse, c_btn_txt)
  elseif modo_actual == 4 then
    render_pantalla_visor_nota(c_fondo, c_display, c_txt_dis, c_btn_bse, c_btn_txt)
  elseif modo_actual == 5 then
    render_pantalla_acercade()
  end
end


-- =========================================================
-- HELPERS VISUALES MATERIAL DESIGN (100% SEGUROS PARA MIPS)
-- =========================================================
function md_card(x1, y1, x2, y2, col_bg, col_border, col_shadow)
  -- Sombra de elevacion inferior y derecha (estilo Material Elevation)
  if col_shadow then
    line(x1 + 1, y2 + 1, x2 + 1, y2 + 1, col_shadow)
    line(x2 + 1, y1 + 1, x2 + 1, y2 + 1, col_shadow)
  end
  -- Cuerpo principal de la tarjeta
  rectfill(x1, y1, x2, y2, col_bg)
  if col_border then
    rect(x1, y1, x2, y2, col_border)
  end
  -- Esquinas suavizadas (recorte sutil de 1px para look moderno)
  pset(x1, y1, 0)
  pset(x2, y1, 0)
  pset(x1, y2, 0)
  pset(x2, y2, 0)
end

function md_switch(x, y, estado_on, col_track_on, col_track_off)
  local c_trk = estado_on and (col_track_on or 3) or (col_track_off or 5)
  local c_thb = estado_on and 11 or 6
  rectfill(x, y, x + 13, y + 6, c_trk)
  pset(x, y, 0) pset(x + 13, y, 0) pset(x, y + 6, 0) pset(x + 13, y + 6, 0)
  if estado_on then
    rectfill(x + 7, y + 1, x + 12, y + 5, c_thb)
  else
    rectfill(x + 1, y + 1, x + 6, y + 5, c_thb)
  end
end


function render_selector_idioma()
  cls(0)

  -- Helper local de caja redondeada Material 3 (curva 2px adaptada al fondo)
  local function m3_box(x1, y1, x2, y2, col_bg, col_brd, col_outer, elev)
    if elev then
      line(x1 + 2, y2 + 1, x2 - 2, y2 + 1, 0)
    end
    rectfill(x1, y1, x2, y2, col_bg)
    if col_brd then
      rect(x1, y1, x2, y2, col_brd)
      pset(x1 + 1, y1 + 1, col_brd)
      pset(x2 - 1, y1 + 1, col_brd)
      pset(x1 + 1, y2 - 1, col_brd)
      pset(x2 - 1, y2 - 1, col_brd)
    end
    pset(x1, y1, col_outer) pset(x1 + 1, y1, col_outer) pset(x1, y1 + 1, col_outer)
    pset(x2, y1, col_outer) pset(x2 - 1, y1, col_outer) pset(x2, y1 + 1, col_outer)
    pset(x1, y2, col_outer) pset(x1 + 1, y2, col_outer) pset(x1, y2 - 1, col_outer)
    pset(x2, y2, col_outer) pset(x2 - 1, y2, col_outer) pset(x2, y2 - 1, col_outer)
  end

  -- 1. TOP APP BAR MATERIAL 3
  rectfill(0, 0, 127, 14, 1)
  line(0, 15, 127, 15, 12)
  -- Mini-icono mundo
  rect(5, 4, 9, 8, 12)
  line(7, 4, 7, 8, 12)
  line(5, 6, 9, 6, 12)
  print("add notes xtree", 13, 5, 7)

  -- Pildora de paso (1/2)
  m3_box(103, 2, 124, 12, 0, 12, 1, false)
  print("1/2", 108, 4, 12)

  print("select language:", 7, 19, 6)

  -- 2. TARJETA CONTENEDORA DE IDIOMAS
  m3_box(5, 27, 122, 111, 1, 5, 0, false)

  -- Interpolacion suave del selector vertical (Selection Glide)
  local y_meta_lang = 29 + (cursor_idioma - 1) * 7
  lang_sel_y = lang_sel_y or y_meta_lang
  local diff_l = y_meta_lang - lang_sel_y
  if abs(diff_l) <= 1 then
    lang_sel_y = y_meta_lang
  else
    lang_sel_y = lang_sel_y + flr(diff_l * 0.5)
  end

  -- Pildora activa deslizante
  local sy_l = flr(lang_sel_y)
  rectfill(8, sy_l, 119, sy_l + 6, 12)
  pset(8, sy_l, 1) pset(119, sy_l, 1)
  pset(8, sy_l + 6, 1) pset(119, sy_l + 6, 1)
  circfill(13, sy_l + 3, 1, 7)

  for i = 1, 11 do
    local ly = 30 + (i - 1) * 7
    local texto_menu = lista_idiomas[i]
    local sel = (i == cursor_idioma and abs(y_meta_lang - sy_l) <= 2)
    print(texto_menu, 18, ly, sel and 0 or 6)
  end

  -- 3. BOTTOM ACTION BAR
  rectfill(0, 115, 127, 127, 1)
  line(0, 115, 127, 115, 5)
  m3_box(34, 117, 93, 126, 3, 11, 1, false)
  print("(a) confirm", 42, 119, 11)
end


function render_selector_perfil()
  cls(0)

  local function m3_box(x1, y1, x2, y2, col_bg, col_brd, col_outer, elev)
    if elev then
      line(x1 + 2, y2 + 1, x2 - 2, y2 + 1, 0)
    end
    rectfill(x1, y1, x2, y2, col_bg)
    if col_brd then
      rect(x1, y1, x2, y2, col_brd)
      pset(x1 + 1, y1 + 1, col_brd)
      pset(x2 - 1, y1 + 1, col_brd)
      pset(x1 + 1, y2 - 1, col_brd)
      pset(x2 - 1, y2 - 1, col_brd)
    end
    pset(x1, y1, col_outer) pset(x1 + 1, y1, col_outer) pset(x1, y1 + 1, col_outer)
    pset(x2, y1, col_outer) pset(x2 - 1, y1, col_outer) pset(x2, y1 + 1, col_outer)
    pset(x1, y2, col_outer) pset(x1 + 1, y2, col_outer) pset(x1, y2 - 1, col_outer)
    pset(x2, y2, col_outer) pset(x2 - 1, y2, col_outer) pset(x2, y2 - 1, col_outer)
  end

  local mat_sys = textos_sistema[idioma_actual]
  local k2 = 2
  local t_header = mat_sys[k2]

  -- 1. TOP APP BAR MATERIAL 3
  rectfill(0, 0, 127, 14, 1)
  line(0, 15, 127, 15, 14)
  print(t_header, 7, 5, 7)

  -- Pildora de paso (2/2)
  m3_box(103, 2, 124, 12, 0, 14, 1, false)
  print("2/2", 108, 4, 14)

  -- 2. TARJETAS INDIVIDUALES DE PERFIL CON SELECCION DESLIZANTE
  local y_meta_p = 23 + (cursor_perfil - 1) * 26
  perf_sel_y = perf_sel_y or y_meta_p
  local diff_p = y_meta_p - perf_sel_y
  if abs(diff_p) <= 1 then
    perf_sel_y = y_meta_p
  else
    perf_sel_y = perf_sel_y + flr(diff_p * 0.45)
  end

  -- Tarjetas base en reposo
  for i = 1, 3 do
    local ly = 23 + (i - 1) * 26
    m3_box(10, ly, 117, ly + 20, 1, 5, 0, false)
  end

  -- Selector elevado deslizante
  local sy_p = flr(perf_sel_y)
  m3_box(10, sy_p, 117, sy_p + 20, 2, 14, 0, true)
  rectfill(11, sy_p + 3, 12, sy_p + 17, 14)

  -- Contenido de cada tarjeta (Radio button + texto)
  for i = 1, 3 do
    local ly = 23 + (i - 1) * 26
    local texto_opcion = mat_sys[2 + i]
    local sel = (i == cursor_perfil and abs(y_meta_p - sy_p) <= 3)

    if sel then
      circ(22, ly + 10, 3, 14)
      circfill(22, ly + 10, 1, 7)
      print(texto_opcion, 32, ly + 8, 7)
    else
      circ(22, ly + 10, 3, 6)
      print(texto_opcion, 32, ly + 8, 6)
    end
  end

  -- 3. BOTTOM ACTION BAR + BOTON CONFIRMAR
  rectfill(0, 106, 127, 127, 1)
  line(0, 106, 127, 106, 5)
  m3_box(38, 110, 89, 123, 3, 11, 1, true)
  print("(a) ok", 52, 114, 11)
end

-- =========================================================
-- PROYECTO: ADD NOTES XTREE ULTRA-COMPATIBLE [v0.16]
-- PARTE 3 DE 4: MENÚ DE NOTAS Y MASCOTA CON EXPRESIONES
-- =========================================================

function actualizar_menu_principal_notas()
  if cooldown_teclado and cooldown_teclado > 0 then
    if not btn(4) and not btnp(4) and stat(30) != 13 then
      cooldown_teclado = cooldown_teclado - 1
    end
    bloqueo_a = true
    return
  end

  local total_actual = #lista_notas
  local max_opciones = total_actual + 1
  
  if not btn(4) and not btnp(4) and stat(30) != 13 then
    bloqueo_a = false
  end
  local b_oprimido = btn(5) or stat(30) == 14
  
  if not b_oprimido then
    if btnp(2) then cursor_menu = cursor_menu - 1 if cursor_menu < 0 then cursor_menu = max_opciones end end 
    if btnp(3) then cursor_menu = cursor_menu + 1 if cursor_menu > max_opciones then cursor_menu = 0 end end 
    
    if cursor_menu == 0 then
      if btnp(0) then columna_menu_cero = 1 end
      if btnp(1) then columna_menu_cero = 2 end
    end
    
    if not bloqueo_a then
      if cursor_menu == 0 then
        if columna_menu_cero == 1 and btnp(4) then
          cursor_idioma = idioma_actual
          cursor_perfil = perfil_sexo
          modo_actual = 0
          return
        end
        
        if columna_menu_cero == 2 and btnp(4) then
          config_abierta = true
          config_cursor = 1
          confirma_borrado = false
          anim_cfg_y = 112
          return
        end
        
      elseif btnp(4) and cursor_menu == 1 then
        if total_actual < max_notas_app() then
          texto_nota_buffer = ""
          cursor_texto_pos = 1
          modo_actual = 3 
          inicializar_teclado_config_segura()
        end
      elseif btnp(4) then
        nota_seleccionada_idx = cursor_menu - 1
        visor_scroll_y = 0
        modo_actual = 4 
      end
    end
  end

  local presiona_abajo = btn(3) or stat(30) == 6
  if b_oprimido and presiona_abajo and cursor_menu > 1 then
    if not bloqueo_borrar_combo then
      bloqueo_borrar_combo = true 
      local idx_a_borrar = cursor_menu - 1
      if idx_a_borrar == 1 and config_pin_nota == 1 then
        aviso_texto = "pin!"
        aviso_timer = 35
        estado_emocional = 2
        cronometro_emocion = 0
      else
        eliminar_nota_seleccionada(idx_a_borrar)
      end
    end
  else
    bloqueo_borrar_combo = false 
  end
end



function render_pantalla_menu_notas(c_fondo, c_display, c_txt_dis, c_btn_bse, c_btn_txt)
  cls(c_fondo)

  local function m3_box(x1, y1, x2, y2, col_bg, col_brd, col_outer, elev)
    if elev then
      line(x1 + 2, y2 + 1, x2 - 2, y2 + 1, 0)
    end
    rectfill(x1, y1, x2, y2, col_bg)
    if col_brd then
      rect(x1, y1, x2, y2, col_brd)
      pset(x1 + 1, y1 + 1, col_brd)
      pset(x2 - 1, y1 + 1, col_brd)
      pset(x1 + 1, y2 - 1, col_brd)
      pset(x2 - 1, y2 - 1, col_brd)
    end
    pset(x1, y1, col_outer) pset(x1 + 1, y1, col_outer) pset(x1, y1 + 1, col_outer)
    pset(x2, y1, col_outer) pset(x2 - 1, y1, col_outer) pset(x2, y1 + 1, col_outer)
    pset(x1, y2, col_outer) pset(x1 + 1, y2, col_outer) pset(x1, y2 - 1, col_outer)
    pset(x2, y2, col_outer) pset(x2 - 1, y2, col_outer) pset(x2, y2 - 1, col_outer)
  end

  local mat_sys = textos_sistema[idioma_actual]
  local k6, k7, k10, k11 = 6, 7, 10, 11
  local t_lang = mat_sys[k6]
  local t_crear = mat_sys[k7]
  local t_vacio = mat_sys[k11]
  local total_actual = #lista_notas

  -- 1. TOP APP BAR MATERIAL
  rectfill(0, 0, 127, 13, c_display)
  line(0, 14, 127, 14, c_btn_bse)
  print("add notes xtree", 5, 4, c_txt_dis)

  m3_box(89, 2, 124, 11, c_fondo, c_btn_bse, c_display, false)
  print(str_reloj, 92, 4, c_btn_txt)

  -- 2. SUBHEADER + CHIPS SUPERIORES
  print(t_lang .. " " .. total_actual .. "/" .. max_notas_app(), 5, 18, c_btn_txt)

  local tag_lang = codigos_idioma[idioma_actual] or "es"
  local c1_sel = (cursor_menu == 0 and columna_menu_cero == 1)
  local c2_sel = (cursor_menu == 0 and columna_menu_cero == 2)

  local meta_chip_x = (columna_menu_cero == 1) and 83 or 106
  chip0_anim_x = chip0_anim_x or meta_chip_x
  if abs(meta_chip_x - chip0_anim_x) <= 2 then
    chip0_anim_x = meta_chip_x
  else
    chip0_anim_x = chip0_anim_x + flr((meta_chip_x - chip0_anim_x) * 0.5)
  end

  m3_box(83, 16, 103, 24, c1_sel and c_btn_bse or c_display, c1_sel and c_btn_txt or c_btn_bse, c_fondo, c1_sel)
  print(tag_lang, 90, 18, c1_sel and c_btn_txt or c_txt_dis)

  m3_box(106, 16, 123, 24, c2_sel and c_btn_bse or c_display, c2_sel and c_btn_txt or c_btn_bse, c_fondo, c2_sel)
  local col_eng = c2_sel and c_btn_txt or c_txt_dis
  pset(114, 19, col_eng) pset(113, 20, col_eng) pset(115, 20, col_eng) pset(114, 21, col_eng)

  if cursor_menu == 0 then
    local w_ind = (columna_menu_cero == 1) and 14 or 11
    rectfill(chip0_anim_x + 3, 25, chip0_anim_x + 3 + w_ind, 25, c_btn_txt)
  end

  -- 3. BOTON PRINCIPAL DE ACCION ("Crear nota?")
  if cursor_menu == 1 then
    m3_box(5, 28, 122, 39, c_btn_bse, c_btn_txt, c_fondo, true)
    rectfill(6, 30, 7, 37, c_btn_txt)
    circfill(14, 33, 3, c_btn_txt)
    line(13, 33, 15, 33, c_btn_bse)
    line(14, 32, 14, 34, c_btn_bse)
    print(t_crear, 21, 31, c_btn_txt)
  else
    m3_box(5, 28, 122, 39, c_display, c_btn_bse, c_fondo, false)
    circfill(14, 33, 3, c_btn_bse)
    line(13, 33, 15, 33, c_btn_txt)
    line(14, 32, 14, 34, c_btn_txt)
    print(t_crear, 21, 31, c_txt_dis)
  end
  -- 4. LISTA DE NOTAS ESTILO MATERIAL NOTE CARDS CON DESLIZAMIENTO SUAVE
  if total_actual == 0 then
    m3_box(5, 43, 122, 108, c_display, c_btn_bse, c_fondo, false)
    print("< " .. t_vacio .. " >", 40, 72, c_btn_bse)
  else
    local zoom_on = (config_zoom == 1)
    local alto_card = zoom_on and 18 or 12
    local paso_y = zoom_on and 21 or 14
    local max_vis = zoom_on and 3 or 4

    local nota_activa = max(1, cursor_menu - 1)
    local offset_lista = 0
    if nota_activa > max_vis then
      offset_lista = nota_activa - max_vis
    end

    local fila_sel_rel = nota_activa - offset_lista
    local y_meta_nota = 43 + (fila_sel_rel - 1) * paso_y
    menu_sel_y = menu_sel_y or y_meta_nota
    local diff_m = y_meta_nota - menu_sel_y
    if abs(diff_m) <= 1 then
      menu_sel_y = y_meta_nota
    else
      menu_sel_y = menu_sel_y + flr(diff_m * 0.45)
    end

    clip(4, 42, 120, 67)

    for i = 1, total_actual do
      local fila_rel = i - offset_lista
      if fila_rel >= 1 and fila_rel <= max_vis then
        local ny = 43 + (fila_rel - 1) * paso_y
        m3_box(5, ny, 118, ny + alto_card, c_display, c_btn_bse, c_fondo, false)
      end
    end

    if cursor_menu >= 2 then
      local sy_m = flr(menu_sel_y)
      m3_box(5, sy_m, 118, sy_m + alto_card, c_btn_bse, c_btn_txt, c_fondo, true)
      rectfill(6, sy_m + 3, 7, sy_m + alto_card - 3, c_btn_txt)
    end

    for i = 1, total_actual do
      local fila_rel = i - offset_lista
      if fila_rel >= 1 and fila_rel <= max_vis then
        local ny = 43 + (fila_rel - 1) * paso_y
        local sel = (cursor_menu == (i + 1))
        local col_txt = sel and c_btn_txt or c_txt_dis
        local col_ico = sel and c_btn_txt or c_btn_bse
        local ty_txt = zoom_on and (ny + 6) or (ny + 4)

        local ix, iy = 11, ty_txt
        rect(ix, iy - 1, ix + 4, iy + 5, col_ico)
        line(ix + 1, iy + 1, ix + 3, iy + 1, col_ico)
        line(ix + 1, iy + 3, ix + 3, iy + 3, col_ico)

        local titulo_nota = sub(lista_notas[i], 1, 14) .. "..."
        print(i .. ". " .. titulo_nota, 19, ty_txt, col_txt)

        -- Icono de chincheta dorada (color 10) a la derecha si es la Nota #1 fijada
        if i == 1 and config_pin_nota == 1 then
          local px_pin = 110
          line(px_pin + 1, ty_txt, px_pin + 3, ty_txt, 10)
          rectfill(px_pin, ty_txt + 1, px_pin + 4, ty_txt + 2, 10)
          line(px_pin + 2, ty_txt + 3, px_pin + 2, ty_txt + 5, 9)
        end
      end
    end

    clip()

    if total_actual > max_vis then
      rectfill(121, 43, 123, 106, c_display)
      local th = max(14, flr(63 * (max_vis / total_actual)))
      local ty_s = 43 + flr(((nota_activa - 1) / (total_actual - 1)) * (63 - th))
      rectfill(121, ty_s, 123, ty_s + th, c_btn_txt)
    end
  end

  -- 5. BOTTOM NAVIGATION / STATUS BAR MATERIAL 3
  rectfill(0, 111, 127, 127, c_display)
  line(0, 111, 127, 111, c_btn_bse)

  m3_box(3, 114, 54, 125, c_fondo, c_btn_bse, c_display, false)
  print("t:" .. nombres_temas_notas[idx_tema], 6, 117, c_txt_dis)

  m3_box(73, 114, 124, 125, c_fondo, c_btn_bse, c_display, false)
  print("b+dn:" .. mat_sys[k10], 76, 117, 8)

  -- 6. SNACKBAR / TOAST FLOTANTE MATERIAL 3
  if aviso_timer > 0 then
    local aw = #aviso_texto * 4 + 16
    local ax = 64 - flr(aw / 2)
    m3_box(ax, 54, ax + aw, 68, c_btn_bse, c_btn_txt, c_fondo, true)
    circfill(ax + 6, 61, 2, 11)
    print(aviso_texto, ax + 11, 59, c_btn_txt)
  end

  render_ranita_completa(59, 113)

  if config_abierta then
    render_ventana_opciones_adicionales(c_display, c_btn_bse, c_btn_txt, c_txt_dis)
  end
end



function inicializar_teclado_config_segura()
  teclado_cx = 0 
  teclado_cy = 0
  teclado_max_cx = 6 
  teclado_max_cy = 6
  
  -- Bandera para saber qué página del teclado mostrar (false = letras, true = números)
  teclado_pag_simbolos = false
  
  -- Mapa de letras original
  teclado_mapa_letras = {
    "a","b","c","d","e","f",
    "g","h","i","j","k","l",
    "m","n","o","p","q","r",
    "s","t","u","v","w","x",
    "y","z",".",",","-","?",
    " ","<",">","del","ok","123"
  }
  
  -- Nueva capa con números y caracteres especiales sin alterar el tamaño de la cuadrícula
  teclado_mapa_simbolos = {
    "1","2","3","4","5","6",
    "7","8","9","0","+","-",
    "*","/","=","%","[","]",
    "(",")","{","}","@",":"
    ,"#","$","&","_",";","!",
    " ","<",">","del","ok","abc"
  }
  
  -- El mapa activo apunta inicialmente a las letras
  teclado_mapa = teclado_mapa_letras
end


function render_ranita_completa(x, y)
  local offset_y = flr(sin(ranita_anim / 60) * 1.5)
  local ry = y + offset_y
  local color_cuerpo = 11 
  local color_borde = 3   
  local color_boca = 8    
  
  -- Cuerpo base simétrico
  rectfill(x, ry + 2, x + 10, ry + 10, color_borde)
  rectfill(x + 1, ry + 3, x + 9, ry + 10, color_cuerpo)
  
  if estado_emocional == 1 then
    -- 1. NORMAL: Ojos completos perfectamente alineados
    rectfill(x, ry, x + 2, ry + 2, color_borde)
    rectfill(x + 8, ry, x + 10, ry + 2, color_borde)
    rectfill(x + 1, ry + 1, x + 2, ry + 2, 7)
    rectfill(x + 8, ry + 1, x + 9, ry + 2, 7)
    pset(x + 1, ry + 2, 0) 
    pset(x + 9, ry + 2, 0)
    rectfill(x + 3, ry + 7, x + 7, ry + 7, color_boca)

  elseif estado_emocional == 2 then
    -- 2. PENSATIVA / CURIOSA: Mirando hacia arriba
    rectfill(x, ry, x + 2, ry + 2, color_borde)
    rectfill(x + 8, ry, x + 10, ry + 2, color_borde)
    rectfill(x + 1, ry + 1, x + 2, ry + 2, 7)
    rectfill(x + 8, ry + 1, x + 9, ry + 2, 7)
    pset(x + 2, ry + 1, 0) 
    pset(x + 9, ry + 1, 0)
    pset(x + 5, ry + 7, color_boca)

  elseif estado_emocional == 3 then
    -- 3. SORPRENDIDA: Ojos abiertos y boca abierta
    rectfill(x, ry, x + 2, ry + 2, color_borde)
    rectfill(x + 8, ry, x + 10, ry + 2, color_borde)
    rectfill(x + 1, ry + 1, x + 2, ry + 2, 7)
    rectfill(x + 8, ry + 1, x + 9, ry + 2, 7)
    pset(x + 1, ry + 1, 0)
    pset(x + 9, ry + 1, 0)
    rectfill(x + 3, ry + 6, x + 7, ry + 8, color_borde)
    rectfill(x + 4, ry + 7, x + 6, ry + 8, 7)

  elseif estado_emocional == 4 then
    -- 4. SONRIENTE (CORREGIDA): Ambos ojos simétricos + sonrisa feliz
    rectfill(x, ry, x + 2, ry + 2, color_borde)
    rectfill(x + 8, ry, x + 10, ry + 2, color_borde)
    rectfill(x + 1, ry + 1, x + 2, ry + 2, 7)
    rectfill(x + 8, ry + 1, x + 9, ry + 2, 7)
    pset(x + 1, ry + 2, 0)
    pset(x + 9, ry + 2, 0)
    pset(x + 3, ry + 7, color_boca)
    rectfill(x + 4, ry + 8, x + 6, ry + 8, color_boca)
    pset(x + 7, ry + 7, color_boca)

  elseif estado_emocional == 5 then
    -- 5. ESTILO COOL (Lentes oscuros + sonrisa)
    rectfill(x, ry, x + 2, ry + 2, color_borde)
    rectfill(x + 8, ry, x + 10, ry + 2, color_borde)
    rectfill(x, ry + 1, x + 10, ry + 3, 0)
    pset(x + 1, ry + 1, 7)
    pset(x + 8, ry + 1, 7)
    pset(x + 3, ry + 7, color_boca)
    rectfill(x + 4, ry + 8, x + 6, ry + 8, color_boca)
    pset(x + 7, ry + 7, color_boca)

  elseif estado_emocional == 6 then
    -- 6. DORMIDA: Ojos cerrados y "z" animada
    rectfill(x, ry + 1, x + 2, ry + 2, color_borde)
    rectfill(x + 8, ry + 1, x + 10, ry + 2, color_borde)
    line(x, ry + 2, x + 2, ry + 2, 0)
    line(x + 8, ry + 2, x + 10, ry + 2, 0)
    pset(x + 5, ry + 7, color_boca)
    if ranita_anim < 30 then
      pset(x + 11, ry - 1, 7)
      pset(x + 12, ry - 1, 7)
      pset(x + 11, ry, 7)
      pset(x + 12, ry, 7)
    end

  else
    -- 7. ESTILO PRO / CORONA DORADA: Ojos simétricos + corona arriba
    rectfill(x, ry, x + 2, ry + 2, color_borde)
    rectfill(x + 8, ry, x + 10, ry + 2, color_borde)
    rectfill(x + 1, ry + 1, x + 2, ry + 2, 7)
    rectfill(x + 8, ry + 1, x + 9, ry + 2, 7)
    pset(x + 1, ry + 2, 0)
    pset(x + 9, ry + 2, 0)
    -- Corona dorada (color 10) centrada sobre la cabeza
    line(x + 3, ry + 1, x + 7, ry + 1, 10)
    pset(x + 3, ry, 10)
    pset(x + 5, ry - 1, 10)
    pset(x + 7, ry, 10)
    pset(x + 5, ry, 8)
    -- Sonrisa
    pset(x + 3, ry + 7, color_boca)
    rectfill(x + 4, ry + 8, x + 6, ry + 8, color_boca)
    pset(x + 7, ry + 7, color_boca)
  end
end

function obtener_sugerencia_palabra()
  if config_autocomp != 1 then return "" end
  local txt = sub(texto_nota_buffer or "", 1, cursor_texto_pos - 1)
  if #txt == 0 then return "" end

  local palabra = ""
  for i = #txt, 1, -1 do
    local ch = sub(txt, i, i)
    if ch == " " then break end
    palabra = ch .. palabra
  end
  if #palabra < 1 then return "" end

  local dic = dict_autocomp[idioma_actual] or ""
  local actual = ""
  for i = 1, #dic + 1 do
    local ch = (i <= #dic) and sub(dic, i, i) or " "
    if ch == " " then
      if #actual > #palabra and sub(actual, 1, #palabra) == palabra then
        return sub(actual, #palabra + 1)
      end
      actual = ""
    else
      actual = actual .. ch
    end
  end
  return ""
end


function actualizar_teclado_virtual()
  -- 1. Evaluar salida o combos B + Direccion
  if btn_teclado_modo == 0 then
    if btnp(5) or stat(30) == 14 then
      modo_actual = 2
      cursor_menu = 1
      bloqueo_a = false
      cooldown_teclado = 10
      return
    end
  else
    local b_presionado = btn(5) or stat(30) == 14
    local gatillo_capa = false

    if btn_teclado_modo == 1 and b_presionado and btnp(2) then
      gatillo_capa = true
      combo_b_usado = true
    elseif btn_teclado_modo == 2 and b_presionado and btnp(3) then
      gatillo_capa = true
      combo_b_usado = true
    elseif btn_teclado_modo == 3 and b_presionado and btnp(0) then
      gatillo_capa = true
      combo_b_usado = true
    elseif btn_teclado_modo == 4 and b_presionado and btnp(1) then
      gatillo_capa = true
      combo_b_usado = true
    end

    if gatillo_capa then
      if teclado_mapa == teclado_mapa_letras then
        teclado_mapa = teclado_mapa_simbolos
      else
        teclado_mapa = teclado_mapa_letras
      end
      return
    end

    if b_presionado then
      b_estaba_activo = true
      return
    elseif b_estaba_activo then
      b_estaba_activo = false
      if not combo_b_usado then
        modo_actual = 2
        cursor_menu = 1
        bloqueo_a = false
        cooldown_teclado = 10
        return
      end
      combo_b_usado = false
    end
  end

  -- 2. Movimiento por cuadricula (6 filas normal, 7 filas si autocompletado esta ON)
  local max_filas = (config_autocomp == 1) and 7 or 6
  if btnp(0) and teclado_cy < 6 then teclado_cx = (teclado_cx - 1) % teclado_max_cx end
  if btnp(1) and teclado_cy < 6 then teclado_cx = (teclado_cx + 1) % teclado_max_cx end
  if btnp(2) then teclado_cy = (teclado_cy - 1) % max_filas end
  if btnp(3) then teclado_cy = (teclado_cy + 1) % max_filas end

  -- 3. Seleccion con boton A protegida contra micro-rebotes de hardware en TreeFrogUI
  local a_presionado = btn(4) or stat(30) == 13
  local b_activo = btn(5) or stat(30) == 14
  kb_debounce_a = kb_debounce_a or 0

  if a_presionado and not b_activo then
    if not bloqueo_a and kb_debounce_a == 0 then
      bloqueo_a = true
      kb_debounce_a = 5 -- Exige 5 frames limpios tras soltar antes de permitir otro clic
      
      if config_autocomp == 1 and teclado_cy == 6 then
        if #sugerencia_actual > 0 then
          local comp = sugerencia_actual .. " "
          for j = 1, #comp do
            procesar_caracter_seguro(sub(comp, j, j))
          end
        end
      else
        local idx = teclado_cy * teclado_max_cx + teclado_cx + 1
        local car = teclado_mapa[idx]
        
        if car == "123" then
          teclado_mapa = teclado_mapa_simbolos
        elseif car == "abc" then
          teclado_mapa = teclado_mapa_letras
        elseif car then
          procesar_caracter_seguro(car)
        end
      end
    end
  else
    -- Solo libera el cerrojo cuando A esta fisicamente suelto y pasan los frames de estabilidad
    if not a_presionado then
      if kb_debounce_a > 0 then
        kb_debounce_a = kb_debounce_a - 1
      else
        bloqueo_a = false
      end
    end
  end
end

function procesar_caracter_seguro(car)
  texto_nota_buffer = texto_nota_buffer or ""
  local lim_c = max_chars_nota()

  if car == "ok" then
    if #texto_nota_buffer > 0 then
      pcall(function() cartdata("xtree_notes_pro") end)
      
      if nota_seleccionada_idx then
        lista_notas[nota_seleccionada_idx] = texto_nota_buffer
      else
        if config_pin_nota == 1 and #lista_notas >= 1 then
          add(lista_notas, texto_nota_buffer, 2)
        else
          add(lista_notas, texto_nota_buffer, 1)
        end
      end
      
      guardar_todo_en_sd()
      agregar_nota_a_txt_progresivo(texto_nota_buffer)

      local mat_sys = textos_sistema[idioma_actual]
      local idx_gdr = 13
      aviso_texto = mat_sys[idx_gdr] .. "!"
      aviso_timer = 45
      estado_emocional = 7
      cronometro_emocion = 0
    end
    
    modo_actual = 2
    cursor_menu = 1
    nota_seleccionada_idx = nil
    bloqueo_a = true
    cooldown_teclado = 10
    return
    
  elseif car == "del" then
    if #texto_nota_buffer > 0 and cursor_texto_pos > 1 then
      local parte1 = sub(texto_nota_buffer, 1, cursor_texto_pos - 2)
      local parte2 = sub(texto_nota_buffer, cursor_texto_pos)
      texto_nota_buffer = parte1 .. parte2
      cursor_texto_pos = cursor_texto_pos - 1
    end
    return
    
  elseif car == "clr" then
    texto_nota_buffer = ""
    cursor_texto_pos = 1
    return
    
  elseif car == "<" then
    if cursor_texto_pos > 1 then cursor_texto_pos = cursor_texto_pos - 1 end
    return
    
  elseif car == ">" then
    if cursor_texto_pos <= #texto_nota_buffer then cursor_texto_pos = cursor_texto_pos + 1 end
    return
  end

  if #texto_nota_buffer < lim_c then
    local parte1 = sub(texto_nota_buffer, 1, cursor_texto_pos - 1)
    local parte2 = sub(texto_nota_buffer, cursor_texto_pos)
    texto_nota_buffer = parte1 .. car .. parte2
    cursor_texto_pos = cursor_texto_pos + 1
  end
end


function render_pantalla_teclado_virtual(c_fondo, c_display, c_txt_dis, c_btn_bse, c_btn_txt)
  cls(c_fondo)

  -- Helper de caja redondeada limpia (curva adaptada al fondo exterior)
  local function m3_box(x1, y1, x2, y2, col_bg, col_brd, col_outer, elev)
    if elev then
      line(x1 + 2, y2 + 1, x2 - 2, y2 + 1, 0)
    end
    rectfill(x1, y1, x2, y2, col_bg)
    if col_brd then
      rect(x1, y1, x2, y2, col_brd)
      pset(x1 + 1, y1 + 1, col_brd)
      pset(x2 - 1, y1 + 1, col_brd)
      pset(x1 + 1, y2 - 1, col_brd)
      pset(x2 - 1, y2 - 1, col_brd)
    end
    pset(x1, y1, col_outer) pset(x1 + 1, y1, col_outer) pset(x1, y1 + 1, col_outer)
    pset(x2, y1, col_outer) pset(x2 - 1, y1, col_outer) pset(x2, y1 + 1, col_outer)
    pset(x1, y2, col_outer) pset(x1 + 1, y2, col_outer) pset(x1, y2 - 1, col_outer)
    pset(x2, y2, col_outer) pset(x2 - 1, y2, col_outer) pset(x2, y2 - 1, col_outer)
  end

  -- 1. CAMPO DE TEXTO SUPERIOR (Material Outlined TextField)
  m3_box(3, 2, 124, 24, c_display, c_btn_txt, c_fondo, true)
  rectfill(4, 5, 5, 21, c_btn_txt)

  local texto_imprimir = texto_nota_buffer or ""
  if ranita_anim % 30 < 15 then
    local p1 = sub(texto_imprimir, 1, cursor_texto_pos - 1)
    local p2 = sub(texto_imprimir, cursor_texto_pos)
    texto_imprimir = p1 .. "|" .. p2
  end

  sugerencia_actual = obtener_sugerencia_palabra()
  local preview_sug = (config_autocomp == 1 and #sugerencia_actual > 0) and ("[" .. sugerencia_actual .. "]") or ""

  if #texto_imprimir + #preview_sug > 27 then
    texto_imprimir = sub(texto_imprimir, max(1, #texto_imprimir + #preview_sug - 27))
  end

  print(texto_imprimir, 8, 6, c_txt_dis)
  if #preview_sug > 0 then
    print(preview_sug, 8 + (#texto_imprimir * 4), 6, 6)
  end

  -- Pildora contadora dinamica (120 o 2500) integrada en el campo
  local str_kb_cnt = #texto_nota_buffer .. "/" .. max_chars_nota()
  local x_kb_cnt = 119 - (#str_kb_cnt * 4)
  m3_box(x_kb_cnt - 3, 14, 122, 22, c_fondo, c_btn_bse, c_display, false)
  print(str_kb_cnt, x_kb_cnt, 16, c_btn_txt)

  -- 2. PANEL CONTENEDOR DEL TECLADO (Material Keyboard Surface)
  local auto_on = (config_autocomp == 1)
  local y_fin_pad = auto_on and 113 or 101
  m3_box(3, 27, 124, y_fin_pad, c_display, c_btn_bse, c_fondo, false)

  local k_ancho = 16
  local k_alto = 9
  local k_espacio_x = 3
  local k_espacio_y = 2
  local k_inicio_x = 8
  local k_inicio_y = 30

  -- Calculo de posicion suavizada para el cursor de tecla (Key Focus Glide)
  local meta_kx = k_inicio_x + teclado_cx * (k_ancho + k_espacio_x)
  local meta_ky = k_inicio_y + min(5, teclado_cy) * (k_alto + k_espacio_y)
  kb_vis_x = kb_vis_x or meta_kx
  kb_vis_y = kb_vis_y or meta_ky

  local dx_k = meta_kx - kb_vis_x
  local dy_k = meta_ky - kb_vis_y
  if abs(dx_k) <= 2 then kb_vis_x = meta_kx else kb_vis_x = kb_vis_x + flr(dx_k * 0.55) end
  if abs(dy_k) <= 2 then kb_vis_y = meta_ky else kb_vis_y = kb_vis_y + flr(dy_k * 0.55) end

  -- Dibujo de las 36 teclas en reposo con relieve suave
  for cy = 0, 5 do
    for cx = 0, 5 do
      local idx = cy * 6 + cx + 1
      local tecla = teclado_mapa[idx] or ""
      local tx = k_inicio_x + cx * (k_ancho + k_espacio_x)
      local ty = k_inicio_y + cy * (k_alto + k_espacio_y)

      local col_tecla = c_fondo
      local col_brd_k = c_btn_bse
      local col_letra = c_btn_txt

      if tecla == "ok" then
        col_tecla = 3
        col_brd_k = 11
        col_letra = 11
      elseif tecla == "del" then
        col_tecla = 2
        col_brd_k = 8
        col_letra = 8
      elseif tecla == "123" or tecla == "abc" then
        col_tecla = 1
        col_brd_k = 12
        col_letra = 12
      end

      -- Sombra sutil de 1px debajo de cada tecla
      line(tx + 1, ty + k_alto + 1, tx + k_ancho - 1, ty + k_alto + 1, 0)
      rectfill(tx, ty, tx + k_ancho, ty + k_alto, col_tecla)
      rect(tx, ty, tx + k_ancho, ty + k_alto, col_brd_k)
      -- Esquinas redondeadas limpias (1px del color de la superficie del teclado)
      pset(tx, ty, c_display) pset(tx + k_ancho, ty, c_display)
      pset(tx, ty + k_alto, c_display) pset(tx + k_ancho, ty + k_alto, c_display)

      if tecla == " " then
        line(tx + 4, ty + 6, tx + 12, ty + 6, col_letra)
        pset(tx + 4, ty + 5, col_letra)
        pset(tx + 12, ty + 5, col_letra)
      else
        local lx_t = tx + flr((k_ancho + 1 - (#tecla * 4)) / 2)
        print(tecla, lx_t, ty + 2, col_letra)
      end
    end
  end
  -- 3. SELECTOR ELEVADO DESLIZANTE SOBRE LA TECLA ACTIVA (cuando teclado_cy < 6)
  if teclado_cy < 6 then
    local sx_k = flr(kb_vis_x)
    local sy_k = flr(kb_vis_y)
    local idx_sel = teclado_cy * 6 + teclado_cx + 1
    local tecla_sel = teclado_mapa[idx_sel] or ""

    rectfill(sx_k, sy_k, sx_k + k_ancho, sy_k + k_alto, c_btn_txt)
    rect(sx_k, sy_k, sx_k + k_ancho, sy_k + k_alto, 11)
    pset(sx_k, sy_k, c_display) pset(sx_k + k_ancho, sy_k, c_display)
    pset(sx_k, sy_k + k_alto, c_display) pset(sx_k + k_ancho, sy_k + k_alto, c_display)

    if tecla_sel == " " then
      line(sx_k + 4, sy_k + 6, sx_k + 12, sy_k + 6, c_fondo)
      pset(sx_k + 4, sy_k + 5, c_fondo)
      pset(sx_k + 12, sy_k + 5, c_fondo)
    else
      local lx_s = sx_k + flr((k_ancho + 1 - (#tecla_sel * 4)) / 2)
      print(tecla_sel, lx_s, sy_k + 2, c_fondo)
    end
  end

  -- 4. BARRA PREDICTIVA ESTILO MATERIAL SUGGESTION CHIP
  if auto_on then
    local auto_lbls = {
      "autocomp", "autocomp", "uzupeln.", "avtodop.", "autocomp",
      "autocomp", "autocomp", "hokan",    "buquan",   "wanseong", "tamamla"
    }
    local pref_auto = auto_lbls[idioma_actual] or "autocomp"
    local ty_extra = 99
    local tiene_sug = (#sugerencia_actual > 0)
    local lbl_auto = tiene_sug and (pref_auto .. ": +" .. sugerencia_actual) or (pref_auto .. ": ---")

    if teclado_cy == 6 then
      m3_box(8, ty_extra, 119, ty_extra + 10, c_btn_txt, 11, c_display, true)
      print(lbl_auto, 13, ty_extra + 3, c_fondo)
    else
      m3_box(8, ty_extra, 119, ty_extra + 10, c_fondo, tiene_sug and 11 or c_btn_bse, c_display, false)
      print(lbl_auto, 13, ty_extra + 3, tiene_sug and 10 or c_txt_dis)
    end
  end

  -- 5. BOTTOM ACTION BAR CON PILDORAS INTERACTIVAS
  local mat_lang = textos_sistema[idioma_actual]
  local k13, k14 = 13, 14
  local txt_salir = mat_lang[k14]
  local txt_gdr = mat_lang[k13]

  rectfill(0, 115, 127, 127, c_display)
  line(0, 115, 127, 115, c_btn_bse)

  -- Chip Salir (B)
  local lbl_b = "b:" .. txt_salir
  local wb = #lbl_b * 4 + 6
  m3_box(4, 117, 4 + wb, 126, c_fondo, c_btn_bse, c_display, false)
  print(lbl_b, 7, 119, 8)

  -- Chip Guardar / OK (A)
  local lbl_a = "(a):ok/" .. txt_gdr
  local wa = #lbl_a * 4 + 6
  m3_box(123 - wa, 117, 123, 126, c_btn_bse, c_btn_txt, c_display, false)
  print(lbl_a, 126 - wa, 119, c_btn_txt)
end


function actualizar_visor_nota()
  if btnp(2) then visor_scroll_y = max(0, visor_scroll_y - 8) end 
  if btnp(3) then visor_scroll_y = visor_scroll_y + 8 end         

  if btnp(5) then
    modo_actual = 2
    nota_seleccionada_idx = nil
    return
  end

  if btnp(4) then
    texto_nota_buffer = lista_notas[nota_seleccionada_idx] or ""
    cursor_texto_pos = #texto_nota_buffer + 1
    modo_actual = 3 
    inicializar_teclado_config_segura()
  end
end

function render_pantalla_visor_nota(c_fondo, c_display, c_txt_dis, c_btn_bse, c_btn_txt)
  cls(c_fondo)

  local function m3_box(x1, y1, x2, y2, col_bg, col_brd, col_outer, elev)
    if elev then
      line(x1 + 2, y2 + 1, x2 - 2, y2 + 1, 0)
    end
    rectfill(x1, y1, x2, y2, col_bg)
    if col_brd then
      rect(x1, y1, x2, y2, col_brd)
      pset(x1 + 1, y1 + 1, col_brd)
      pset(x2 - 1, y1 + 1, col_brd)
      pset(x1 + 1, y2 - 1, col_brd)
      pset(x2 - 1, y2 - 1, col_brd)
    end
    pset(x1, y1, col_outer) pset(x1 + 1, y1, col_outer) pset(x1, y1 + 1, col_outer)
    pset(x2, y1, col_outer) pset(x2 - 1, y1, col_outer) pset(x2, y1 + 1, col_outer)
    pset(x1, y2, col_outer) pset(x1 + 1, y2, col_outer) pset(x1, y2 - 1, col_outer)
    pset(x2, y2, col_outer) pset(x2 - 1, y2, col_outer) pset(x2, y2 - 1, col_outer)
  end

  local texto_completo = lista_notas[nota_seleccionada_idx] or ""
  local mat_sys = textos_sistema[idioma_actual]
  local k8, k9, k14 = 8, 9, 14

  -- 1. TOP APP BAR MATERIAL 3
  rectfill(0, 0, 127, 14, c_display)
  line(0, 15, 127, 15, c_btn_bse)

  rect(5, 4, 9, 10, c_btn_bse)
  line(6, 6, 8, 6, c_btn_txt)
  line(6, 8, 8, 8, c_btn_txt)
  print(mat_sys[k8] .. " #" .. nota_seleccionada_idx, 13, 5, c_txt_dis)

  -- Pildora contadora dinamica (120 o 2500)
  local str_cnt = #texto_completo .. "/" .. max_chars_nota()
  local x_cnt = 121 - (#str_cnt * 4)
  m3_box(x_cnt - 3, 2, 124, 12, c_fondo, c_btn_bse, c_display, false)
  print(str_cnt, x_cnt, 4, c_btn_txt)

  -- 2. TARJETA DE LECTURA PRINCIPAL
  local zoom_on = (config_zoom == 1)
  local salto_linea = zoom_on and 13 or 10
  local col_texto_nota = zoom_on and c_btn_txt or c_txt_dis

  m3_box(4, 18, 123, 103, c_display, c_btn_bse, c_fondo, true)

  local total_renglones = max(1, flr((#texto_completo + 23) / 24))
  local max_scroll = max(0, (total_renglones * salto_linea) - 76)
  if visor_scroll_y > max_scroll then visor_scroll_y = max_scroll end

  visor_vis_y = visor_vis_y or visor_scroll_y
  local diff_s = visor_scroll_y - visor_vis_y
  if abs(diff_s) <= 1 then
    visor_vis_y = visor_scroll_y
  else
    visor_vis_y = visor_vis_y + flr(diff_s * 0.45)
  end

  clip(6, 20, 111, 81)
  local renglon = 0
  for i = 1, #texto_completo, 24 do
    local fragmento = sub(texto_completo, i, i + 23)
    local ly = 22 + (renglon * salto_linea) - flr(visor_vis_y)
    if ly >= 8 and ly <= 108 then
      print(fragmento, 9, ly, col_texto_nota)
    end
    renglon = renglon + 1
  end
  clip()

  if max_scroll > 0 then
    rectfill(118, 21, 120, 100, c_fondo)
    local bar_h = max(12, flr(79 * (79 / (total_renglones * salto_linea))))
    local bar_y = 21 + flr((flr(visor_vis_y) / max_scroll) * (79 - bar_h))
    rectfill(118, bar_y, 120, bar_y + bar_h, c_btn_txt)
  end

  -- 3. BOTTOM ACTION BAR
  rectfill(0, 108, 127, 127, c_display)
  line(0, 108, 127, 108, c_btn_bse)

  local lbl_edit = "(a):" .. mat_sys[k9]
  local w_edit = #lbl_edit * 4 + 8
  m3_box(4, 112, 4 + w_edit, 124, c_btn_bse, c_btn_txt, c_display, false)
  print(lbl_edit, 8, 116, c_btn_txt)

  local lbl_exit = "(b):" .. mat_sys[k14]
  local x_exit = 4 + w_edit + 4
  local w_exit = #lbl_exit * 4 + 8
  m3_box(x_exit, 112, x_exit + w_exit, 124, c_fondo, c_btn_bse, c_display, false)
  print(lbl_exit, x_exit + 4, 116, c_txt_dis)

  render_ranita_completa(ranita_x, ranita_y)
end


function render_pantalla_acercade()
  cls(0)
  md_card(3, 3, 124, 124, 1, 12, nil)
  
  local mat_sys = textos_sistema[idioma_actual]
  local k15 = 15
  local t_tit = mat_sys[k15]
  local t_ver = "version:"
  local t_dev = "dev:"
  local t_ia  = "colab:"
  local t_mot = "motor:"
  local t_nuc = "core:"
  local t_sys = "sistema:"
  local t_est = "status: compatible"
  local t_atj = "--- atajos ---"
  local t_at1 = "b + up: info"
  local t_at2 = "b + down: borrar nota"
  local t_at3 = "b + left: creditos"
  local t_at4 = "b + right: tema visual"
  local t_at5 = "l1: alternar abc/123"
  local t_fin = "--- gracias por usar ---"
  
  if idioma_actual == 1 then
    t_ver = "version:" t_dev = "desarrollador:" t_ia = "ia colab:" t_mot = "motor:" t_nuc = "nucleo:" t_sys = "sistema:" t_est = "estado: compatible" t_atj = "--- atajos ---" t_at1 = "b + up: info" t_at2 = "b + abajo: borrar nota" t_at3 = "b + izq: creditos" t_at4 = "b + der: tema visual" t_at5 = "l1: alternar abc/123" t_fin = "--- gracias por usar ---"
  elseif idioma_actual == 2 then
    t_ver = "version:" t_dev = "developer:" t_ia = "ai colab:" t_mot = "engine:" t_nuc = "core:" t_sys = "system:" t_est = "status: compatible" t_atj = "--- shortcuts ---" t_at1 = "b + up: info" t_at2 = "b + down: delete note" t_at3 = "b + left: credits" t_at4 = "b + right: change theme" t_at5 = "l1: toggle abc/123" t_fin = "--- thanks for using ---"
  elseif idioma_actual == 3 then
    t_ver = "wersja:" t_dev = "programista:" t_ia = "wspolpraca ia:" t_mot = "silnik:" t_nuc = "rdzen:" t_sys = "system:" t_est = "status: zgodny" t_atj = "--- skroty ---" t_at1 = "b + gora: info" t_at2 = "b + dol: usun notatke" t_at3 = "b + lewo: napisy" t_at4 = "b + prawo: zmien motyw" t_at5 = "l1: przelacz abc/123" t_fin = "--- dziekujemy ---"
  elseif idioma_actual == 4 then
    t_ver = "versiya:" t_dev = "razrabotchik:" t_ia = "ii pomoshch:" t_mot = "dvizhok:" t_nuc = "yadro:" t_sys = "sistema:" t_est = "status: sovmestim" t_atj = "--- knopki ---" t_at1 = "b + vverh: info" t_at2 = "b + vniz: udalit" t_at3 = "b + levo: titry" t_at4 = "b + pravo: smena temy" t_at5 = "l1: pereklyuchit abc/123" t_fin = "--- spasibo vam ---"
  elseif idioma_actual == 5 then
    t_ver = "versao:" t_dev = "desenvolvedor:" t_ia = "ia colab:" t_mot = "motor:" t_nuc = "nucleo:" t_sys = "sistema:" t_est = "estado: compativel" t_atj = "--- atalhos ---" t_at1 = "b + up: info" t_at2 = "b + baixo: apagar nota" t_at3 = "b + esq: creditos" t_at4 = "b + dir: mudar tema" t_at5 = "l1: alternar abc/123" t_fin = "--- obrigado por usar ---"
  elseif idioma_actual == 6 then
    t_ver = "versione:" t_dev = "sviluppatore:" t_ia = "ia colab:" t_mot = "motore:" t_nuc = "core:" t_sys = "sistema:" t_est = "stato: compatibile" t_atj = "--- scorciatoie ---" t_at1 = "b + su: info" t_at2 = "b + giu: elimina nota" t_at3 = "b + sin: crediti" t_at4 = "b + des: cambia tema" t_at5 = "l1: alterna abc/123" t_fin = "--- grazie per l'uso ---"
  elseif idioma_actual == 7 then
    t_ver = "version:" t_dev = "developpeur:" t_ia = "ia colab:" t_mot = "moteur:" t_nuc = "noyau:" t_sys = "systeme:" t_est = "statut: compatible" t_atj = "--- raccourcis ---" t_at1 = "b + haut: info" t_at2 = "b + bas: effacer note" t_at3 = "b + gauche: credits" t_at4 = "b + droite: changer theme" t_at5 = "l1: basculer abc/123" t_fin = "--- merci d'utiliser ---"
  elseif idioma_actual == 8 then
    t_ver = "baajon:" t_dev = "kaihatsusha:" t_ia = "ai kyouryoku:" t_mot = "enjin:" t_nuc = "koa:" t_sys = "shisutemu:" t_est = "joutai: taiou" t_atj = "--- shoutokatto ---" t_at1 = "b + ue: jouhou" t_at2 = "b + shita: sakujo" t_at3 = "b + hidari: kurejitto" t_at4 = "b + migi: teema henkou" t_at5 = "l1: abc/123 kirikae" t_fin = "--- arigatou gozaimasu ---"
  elseif idioma_actual == 9 then
    t_ver = "banben:" t_dev = "kaifazhe:" t_ia = "ai xiezuo:" t_mot = "yinqing:" t_nuc = "hexin:" t_sys = "xitong:" t_est = "zhuangtai: jianrong" t_atj = "--- kuaijiejian ---" t_at1 = "b + shang: xinxi" t_at2 = "b + xia: shanchu" t_at3 = "b + zuo: mingdan" t_at4 = "b + you: huan zhuti" t_at5 = "l1: qiehuan abc/123" t_fin = "--- ganxie shiyong ---"
  elseif idioma_actual == 10 then
    t_ver = "beojeon:" t_dev = "gaebalja:" t_ia = "ai hyeobeop:" t_mot = "enjin:" t_nuc = "koeo:" t_sys = "siseutem:" t_est = "sangtae: hohwan" t_atj = "--- danchukki ---" t_at1 = "b + wi: jeongbo" t_at2 = "b + arae: sakje" t_at3 = "b + oenjjok: keuredit" t_at4 = "b + oreunjjok: tema" t_at5 = "l1: abc/123 jeonhwan" t_fin = "--- gamsahamnida ---"
  elseif idioma_actual == 11 then
    t_ver = "surum:" t_dev = "gelistirici:" t_ia = "yz isbirligi:" t_mot = "motor:" t_nuc = "cekirdek:" t_sys = "sistem:" t_est = "durum: uyumlu" t_atj = "--- kisayollar ---" t_at1 = "b + ust: bilgi" t_at2 = "b + alt: notu sil" t_at3 = "b + sol: emegi gecenler" t_at4 = "b + sag: tema degistir" t_at5 = "l1: abc/123 gecis" t_fin = "--- tesekkurler ---"
  end

  local lineas_creditos = {
    "--- " .. t_tit .. " ---",
    "",
    "app: add notes xtree",
    t_ver .. " v0.16",
    t_dev .. " martstartiv",
    t_ia .. " collaborative ai",
    "",
    t_mot .. " pico-8 (libretro)",
    t_nuc .. " picante8 v-safe",
    t_sys .. " r36hd treefroui",
    t_est,
    "",
    t_atj,
    t_at1,
    t_at2,
    t_at3,
    t_at4,
    t_at5,
    "",
    t_fin
  }

  clip(5, 5, 118, 118)
  for idx = 1, #lineas_creditos do
    local linea = lineas_creditos[idx]
    local ly = flr(creditos_y + (idx - 1) * 11)
    if ly >= -8 and ly <= 130 then
      local col_txt = 7
      if idx == 1 or idx == 13 or idx == 20 then col_txt = 11
      elseif idx == 5 or idx == 6 then col_txt = 12
      elseif idx >= 14 and idx <= 18 then col_txt = 6
      end
      local lx = 64 - (#linea * 4) / 2
      print(linea, lx, ly, col_txt)
    end
  end
  clip()

  creditos_y = creditos_y - creditos_velocidad
  creditos_max_scroll = -(#lineas_creditos * 11)

  if bloqueo_acercade then
    if not btnp(0) and not btn(0) then 
      bloqueo_acercade = false 
    end
  else
    if creditos_y < creditos_max_scroll then
      modo_actual = modo_previo_acercade or 2
    end
    if btnp(4) or btnp(5) or stat(30) == 13 or stat(30) == 14 then
      modo_actual = modo_previo_acercade or 2
    end
  end

  render_ranita_completa(111, 111)
end


function eliminar_nota_seleccionada(idx)
  if idx >= 1 and idx <= #lista_notas then
    -- 1. Elimina la nota de la memoria RAM de PICO-8
    del(lista_notas, lista_notas[idx])
    
    -- 2. Forzamos el enlace con el archivo físico
    pcall(function() cartdata("xtree_notes_pro") end)
    
    -- 3. Volcamos la lista actualizada de forma limpia a la SD
    guardar_todo_en_sd()
    aviso_texto = textos_sistema[idioma_actual][10] .. "!"
    aviso_timer = 45
    estado_emocional = 3
    cronometro_emocion = 0
    
    -- 4. Reseteamos los cursores de forma segura para evitar desbordamientos visuales
    cursor_menu = 1
  end
end

-- [NUEVA FUNCIÓN CRÍTICA]: Motor único de serialización por bloques para TreeFrogUI


function guardar_notas_cstore_12kb()
  if (config_exp_modo != 1 and config_exp_modo != 3) or type(cstore) != "function" then return end
  pcall(function()
    local addr = 0x1000
    poke(addr, #lista_notas)
    addr = addr + 1
    for i = 1, #lista_notas do
      local s = lista_notas[i]
      poke(addr, #s)
      addr = addr + 1
      for c = 1, #s do
        local ch = sub(s, c, c)
        local id_c = 1
        for k = 1, #comp_dict do
          if comp_dict[k] == ch then id_c = k break end
        end
        poke(addr, id_c)
        addr = addr + 1
      end
    end
    cstore(0x1000, 0x1000, addr - 0x1000)
  end)
end


function cargar_notas_cstore_12kb()
  if (config_exp_modo != 1 and config_exp_modo != 3) or type(reload) != "function" then return end
  pcall(function()
    reload(0x1000, 0x1000, 1400)
    local tot = peek(0x1000)
    if tot >= 1 and tot <= total_notas_permitidas then
      lista_notas = {}
      local addr = 0x1001
      for i = 1, tot do
        local l = peek(addr)
        addr = addr + 1
        if l < 0 or l > 120 then l = 0 end
        local txt = ""
        for c = 1, l do
          local id_c = peek(addr)
          addr = addr + 1
          txt = txt .. (comp_dict[id_c] or " ")
        end
        add(lista_notas, txt)
      end
    end
  end)
end


function exportar_notas_printh_txt()
  if (config_exp_modo != 2 and config_exp_modo != 3) or type(printh) != "function" then return end
  pcall(function()
    printh("=== add notes xtree ===", "xtree_notas.txt", true)
    for i = 1, #lista_notas do
      printh(i .. ": " .. lista_notas[i], "xtree_notas.txt", false)
    end
  end)
end


-- Empaqueta 2 IDs de carácter (0..61) en un entero puro de PICO-8 (máx 3965, cero decimales)
function empaquetar_2_chars(c1, c2)
  return (c1 or 0) + ((c2 or 0) * 64)
end

-- Extrae los 2 IDs de carácter desde un entero puro
function desempaquetar_2_chars(val)
  local v = flr(val or 0)
  if v < 0 then v = 0 end
  local c1 = v % 64
  local c2 = flr(v / 64) % 64
  return c1, c2
end

-- =========================================================
-- MOTOR HIBRIDO DE COMPRESION 32-BIT (DICCIONARIO + BCD + 6-BIT)
-- =========================================================
function obtener_mapa_palabras_idioma(id_lang)
  local dic = dict_autocomp[id_lang] or ""
  local nums_univ = "0 1 2 3 4 5 6 7 8 9 10 11 12 13 14 15 16 17 18 19 20 24 25 30 40 45 50 60 70 75 80 90 100 150 200 250 300 500 1000 2000 2025 2026 2027 2028 2030 1234 0000"
  local lista_p, mapa_p = {}, {}

  local function cargar_cadena(cad, min_len)
    local act = ""
    for i = 1, #cad + 1 do
      local ch = (i <= #cad) and sub(cad, i, i) or " "
      if ch == " " then
        if #act >= min_len and not mapa_p[act] and #lista_p < 255 then
          add(lista_p, act)
          mapa_p[act] = #lista_p
        end
        act = ""
      else
        act = act .. ch
      end
    end
  end

  cargar_cadena(dic, 2)
  cargar_cadena(nums_univ, 1)
  return lista_p, mapa_p
end


function max_notas_app()
  return (config_exp_1mb == 1) and 400 or total_notas_permitidas
end

function max_chars_nota()
  return (config_exp_1mb == 1) and 2500 or 120
end

function h32_push_bits(st, val, nbits)
  local tope_slot = (config_exp_1mb == 1) and 250000 or 62
  for b = nbits - 1, 0, -1 do
    local p2 = 2 ^ b
    local bit_v = flr(val / p2) % 2
    if bit_v == 1 then
      st.acc = st.acc + (2 ^ st.bit_pos)
    end
    st.bit_pos = st.bit_pos + 1
    if st.bit_pos >= 15 then
      if st.slot <= tope_slot then
        dset(st.slot, st.acc)
        st.slot = st.slot + 1
        -- Salto continuo del bloque 62 al 72 (protege 63 y reserva 66..71)
        if st.slot == 63 and config_exp_1mb == 1 then
          st.slot = 72
        end
      end
      st.acc = 0
      st.bit_pos = 0
    end
  end
end

function h32_pop_bits(st, nbits)
  local tope_slot = (config_exp_1mb == 1) and 250000 or 62
  local res = 0
  for b = nbits - 1, 0, -1 do
    if st.bit_pos >= 15 then
      st.slot = st.slot + 1
      if st.slot == 63 and config_exp_1mb == 1 then
        st.slot = 72
      end
      if st.slot > tope_slot then return nil end
      st.acc = flr(dget(st.slot) or 0)
      st.bit_pos = 0
    end
    local p2_in = 2 ^ st.bit_pos
    local bit_v = flr(st.acc / p2_in) % 2
    if bit_v == 1 then
      res = res + (2 ^ b)
    end
    st.bit_pos = st.bit_pos + 1
  end
  return res
end



-- Agrega progresivamente una nota al final de xtree_notas.txt sin borrar las anteriores
function agregar_nota_a_txt_progresivo(texto_nota)
  local export_activa = (config_exp_modo == 2 or config_exp_modo == 3)
  if not export_activa then return end

  pcall(function()
    if type(printh) != "function" then return end

    local lbl_nota = {
      "nota", "note", "notatka", "zametka", "nota",
      "nota", "note", "memo", "biji", "memo", "not"
    }
    local lbl_fecha = {
      "fecha", "date", "data", "data", "data",
      "data", "date", "hidzuke", "riqi", "naljja", "tarih"
    }
    local lbl_largo = {
      "largo", "len", "dlug.", "dlina", "tam.",
      "lung.", "long.", "nagasa", "changdu", "giri", "uzunluk"
    }

    local l_n = lbl_nota[idioma_actual] or "nota"
    local l_f = lbl_fecha[idioma_actual] or "fecha"
    local l_l = lbl_largo[idioma_actual] or "largo"
    local cod_id = codigos_idioma[idioma_actual] or "es"

    local y = stat(90) or 2026
    local m = stat(91) or 1
    local d = stat(92) or 1
    local hh = stat(93) or 0
    local mm = stat(94) or 0
    local ss = stat(95) or 0

    local sm = (m < 10) and ("0" .. m) or tostr(m)
    local sd = (d < 10) and ("0" .. d) or tostr(d)
    local sh = (hh < 10) and ("0" .. hh) or tostr(hh)
    local smin = (mm < 10) and ("0" .. mm) or tostr(mm)
    local ssec = (ss < 10) and ("0" .. ss) or tostr(ss)
    local fecha_str = y .. "-" .. sm .. "-" .. sd .. " " .. sh .. ":" .. smin .. ":" .. ssec

    local sep_doble = "========================================"
    local sep_simple = "----------------------------------------"

    -- Sobrescribe desde cero (true) con encabezado limpio y fecha de actualizacion
    printh("ADD NOTES XTREE  |  " .. l_f .. ": " .. fecha_str, "xtree_notes.txt", true)
    printh("total: " .. #lista_notas .. "  |  lang: " .. cod_id, "xtree_notes.txt", false)

    for idx = 1, #lista_notas do
      local txt = lista_notas[idx] or ""
      local pin_tag = (idx == 1 and config_pin_nota == 1) and " [PIN]" or ""

      printh("", "xtree_notes.txt", false)
      printh(sep_doble, "xtree_notes.txt", false)
      printh(l_n .. " #" .. idx .. pin_tag .. "  |  " .. l_l .. ": " .. #txt .. " chars", "xtree_notes.txt", false)
      printh(sep_simple, "xtree_notes.txt", false)

      local pos = 1
      local total_len = #txt
      while pos <= total_len do
        local fin = min(total_len, pos + 41)
        if fin < total_len then
          local corte = fin
          while corte > pos and sub(txt, corte, corte) != " " do
            corte = corte - 1
          end
          if corte > pos then
            fin = corte - 1
          end
        end
        local renglon = sub(txt, pos, fin)
        printh(renglon, "xtree_notes.txt", false)
        pos = fin + 1
        while pos <= total_len and sub(txt, pos, pos) == " " do
          pos = pos + 1
        end
      end

      printh(sep_doble, "xtree_notes.txt", false)
    end
  end)
end


function guardar_todo_en_sd()
  pcall(function()
    dset(0, idioma_actual)
    dset(1, perfil_sexo)
    dset(2, idx_tema)
    dset(3, min(255, #lista_notas))
    
    local pin_val = config_pin_nota or 0
    local m1b_val = config_exp_1mb or 0
    if m1b_val == 1 then config_alm_plus = 1 end
    local empaquetado_config = config_zoom + (config_motivacion * 2) + (btn_teclado_modo * 4) + (config_autocomp * 32) + (config_alm_plus * 64) + (config_exp_modo * 128) + (pin_val * 512) + (m1b_val * 2048)
    dset(4, empaquetado_config)

    if m1b_val == 1 then
      dset(66, #lista_notas)
    end
    
    if config_alm_plus == 1 or m1b_val == 1 then
      local tope_slot = (m1b_val == 1) and 250000 or 62
      local ult_limp = (m1b_val == 1) and max(62, flr(dget(67) or 62)) or 62

      local _, mapa_p = obtener_mapa_palabras_idioma(idioma_actual)
      local st = {slot = 5, acc = 0, bit_pos = 0}

      local mapa_c = {}
      for k = 1, #comp_dict do
        mapa_c[comp_dict[k]] = k
      end

      for i = 1, #lista_notas do
        if st.slot > tope_slot then break end
        local txt = lista_notas[i]
        local pos = 1
        local len_t = #txt

        while pos <= len_t and st.slot <= tope_slot do
          local ch = sub(txt, pos, pos)

          if ch >= "0" and ch <= "9" then
            local j = pos
            while j <= len_t and (j - pos) < 31 do
              local cj = sub(txt, j, j)
              if cj >= "0" and cj <= "9" then j = j + 1 else break end
            end
            local num_str = sub(txt, pos, j - 1)
            local id_num = mapa_p[num_str]
            local con_esp = (j <= len_t and sub(txt, j, j) == " ")

            if id_num and (con_esp or j > len_t) then
              h32_push_bits(st, 0, 1)
              h32_push_bits(st, id_num, 8)
              pos = con_esp and (j + 1) or j
            else
              local cant_d = j - pos
              if cant_d >= 2 then
                h32_push_bits(st, 2, 2)
                h32_push_bits(st, cant_d, 5)
                h32_push_bits(st, con_esp and 1 or 0, 1)
                local k = pos
                while k < j do
                  local rem = j - k
                  if rem >= 3 then
                    h32_push_bits(st, tonum(sub(txt, k, k + 2)) or 0, 10)
                    k = k + 3
                  elseif rem == 2 then
                    h32_push_bits(st, tonum(sub(txt, k, k + 1)) or 0, 7)
                    k = k + 2
                  else
                    h32_push_bits(st, tonum(sub(txt, k, k)) or 0, 4)
                    k = k + 1
                  end
                end
                pos = con_esp and (j + 1) or j
              else
                h32_push_bits(st, 3, 2)
                h32_push_bits(st, mapa_c[ch] or 1, 6)
                pos = pos + 1
              end
            end

          elseif ch >= "a" and ch <= "z" then
            local j = pos
            while j <= len_t do
              local cj = sub(txt, j, j)
              if cj >= "a" and cj <= "z" then j = j + 1 else break end
            end
            local pal = sub(txt, pos, j - 1)
            local id_pal = mapa_p[pal]
            local con_esp = (j <= len_t and sub(txt, j, j) == " ")
            if id_pal and (con_esp or j > len_t) then
              h32_push_bits(st, 0, 1)
              h32_push_bits(st, id_pal, 8)
              pos = con_esp and (j + 1) or j
            else
              for c = pos, j - 1 do
                h32_push_bits(st, 3, 2)
                h32_push_bits(st, mapa_c[sub(txt, c, c)] or 1, 6)
              end
              pos = j
            end

          else
            h32_push_bits(st, 3, 2)
            h32_push_bits(st, mapa_c[ch] or 1, 6)
            pos = pos + 1
          end
        end

        h32_push_bits(st, 3, 2)
        h32_push_bits(st, 0, 6)
      end

      -- Vuelca ultimo bloque parcial o cierra en 0
      if st.slot <= tope_slot then
        dset(st.slot, st.acc)
      end

      -- Limpia unicamente los bloques residuales posteriores al nuevo final
      local s_limp = st.slot + 1
      if s_limp == 63 then s_limp = 72 end
      for s = s_limp, ult_limp do
        if s != 63 and (s < 66 or s > 71) then
          dset(s, 0)
        end
      end

      if m1b_val == 1 then
        dset(67, st.slot)
      end
    else
      for i = 1, total_notas_permitidas do
        local slot_base = 10 + (i - 1) * 130
        if slot_base > 63 then break end
        if i <= #lista_notas then
          local nota_str = lista_notas[i]
          dset(slot_base, #nota_str)
          for c = 1, #nota_str do
            if (slot_base + c) > 63 then break end
            local letra = sub(nota_str, c, c)
            local id_char = 1
            for k = 1, #comp_dict do
              if comp_dict[k] == letra then 
                id_char = k 
                break 
              end
            end
            dset(slot_base + c, id_char)
          end
        else
          dset(slot_base, 0)
        end
      end
    end

    guardar_notas_cstore_12kb()
  end)
end


function cargar_configuracion_inicial()
  local lang, sex, tema = 0, 0, 0
  
  pcall(function()
    cartdata("xtree_notes_pro")
    lang = flr(dget(0) or 0)
    sex = flr(dget(1) or 0)
    tema = flr(dget(2) or 0)
  end)
  
  if lang >= 1 and lang <= 11 then
    idioma_actual = lang
    perfil_sexo = (sex >= 1 and sex <= 3) and sex or 3
    idx_tema = (tema >= 1 and tema <= 7) and tema or 1
    
    local empaquetado_config = flr(dget(4) or 0)
    config_zoom = empaquetado_config % 2
    config_motivacion = flr(empaquetado_config / 2) % 2
    btn_teclado_modo = flr(empaquetado_config / 4) % 8
    config_autocomp = flr(empaquetado_config / 32) % 2
    config_alm_plus = flr(empaquetado_config / 64) % 2
    config_exp_modo = flr(empaquetado_config / 128) % 4
    config_pin_nota = flr(empaquetado_config / 512) % 2
    config_exp_1mb = flr(empaquetado_config / 2048) % 2
    
    if config_zoom < 0 or config_zoom > 1 then config_zoom = 0 end
    if config_motivacion < 0 or config_motivacion > 1 then config_motivacion = 0 end
    if btn_teclado_modo < 0 or btn_teclado_modo > 4 then btn_teclado_modo = 0 end
    if config_autocomp < 0 or config_autocomp > 1 then config_autocomp = 0 end
    if config_alm_plus < 0 or config_alm_plus > 1 then config_alm_plus = 0 end
    if config_exp_modo < 0 or config_exp_modo > 3 then config_exp_modo = 0 end
    if config_pin_nota < 0 or config_pin_nota > 1 then config_pin_nota = 0 end
    if config_exp_1mb < 0 or config_exp_1mb > 1 then config_exp_1mb = 0 end

    lista_notas = {}
    local lim_n = max_notas_app()
    local lim_c = max_chars_nota()
    local total_g = flr(dget(3) or 0)
    if config_exp_1mb == 1 then
      local tot66 = flr(dget(66) or 0)
      if tot66 > 0 then total_g = tot66 end
    end
    if total_g < 0 or total_g > lim_n then total_g = 0 end
    
    if config_alm_plus == 1 or config_exp_1mb == 1 then
      local ult_guardado = (config_exp_1mb == 1) and flr(dget(67) or 62) or 62
      if ult_guardado < 5 then ult_guardado = 62 end
      local tope_slot = ult_guardado
      local lista_p = obtener_mapa_palabras_idioma(idioma_actual)
      local st = {slot = 5, acc = flr(dget(5) or 0), bit_pos = 0}

      for i = 1, total_g do
        if st.slot > tope_slot then break end
        local txt = ""
        local fin_nota = false
        local ceros_seguidos = 0

        while not fin_nota and st.slot <= tope_slot do
          -- Escudo anti-basura si un bloque ampliado viene en 0 desde disco
          if st.slot >= 72 and st.acc == 0 and st.bit_pos == 0 then
            fin_nota = true
            break
          end

          local b0 = h32_pop_bits(st, 1)
          if b0 == nil then break end

          if b0 == 0 then
            local id_p = h32_pop_bits(st, 8)
            if id_p == nil or id_p == 0 then
              ceros_seguidos = ceros_seguidos + 1
              if ceros_seguidos > 3 then break end
            else
              ceros_seguidos = 0
              local pal = lista_p[id_p]
              if pal then
                if #txt > 0 and sub(txt, #txt, #txt) != " " then
                  txt = txt .. " "
                end
                txt = txt .. pal .. " "
              end
            end
          else
            ceros_seguidos = 0
            local b1 = h32_pop_bits(st, 1)
            if b1 == nil then break end

            if b1 == 0 then
              local cant_d = h32_pop_bits(st, 5)
              local con_esp = h32_pop_bits(st, 1)
              if cant_d == nil or cant_d == 0 or con_esp == nil then break end

              local rem = cant_d
              while rem > 0 do
                if rem >= 3 then
                  local v3 = h32_pop_bits(st, 10)
                  if v3 == nil then break end
                  local s3 = tostr(v3)
                  while #s3 < 3 do s3 = "0" .. s3 end
                  txt = txt .. s3
                  rem = rem - 3
                elseif rem == 2 then
                  local v2 = h32_pop_bits(st, 7)
                  if v2 == nil then break end
                  local s2 = tostr(v2)
                  while #s2 < 2 do s2 = "0" .. s2 end
                  txt = txt .. s2
                  rem = rem - 2
                else
                  local v1 = h32_pop_bits(st, 4)
                  if v1 == nil then break end
                  txt = txt .. tostr(v1)
                  rem = rem - 1
                end
              end
              if con_esp == 1 then
                txt = txt .. " "
              end
            else
              local id_c = h32_pop_bits(st, 6)
              if id_c == nil or id_c == 0 then
                fin_nota = true
              else
                txt = txt .. (comp_dict[id_c] or " ")
              end
            end
          end
        end

        if #txt > 0 and sub(txt, #txt, #txt) == " " then
          txt = sub(txt, 1, #txt - 1)
        end
        if #txt > lim_c then txt = sub(txt, 1, lim_c) end
        if #txt > 0 then
          add(lista_notas, txt)
        end
      end
    else
      for i = 1, total_g do
        local slot_base = 10 + (i - 1) * 130
        if slot_base > 63 then break end
        local longitud_texto = flr(dget(slot_base) or 0)
        if longitud_texto <= 0 or longitud_texto > 120 then break end
        
        local texto_reconstruido = ""
        for c = 1, longitud_texto do
          if (slot_base + c) > 63 then break end
          local id_char = flr(dget(slot_base + c) or 1)
          if id_char >= 1 and id_char <= #comp_dict then
            texto_reconstruido = texto_reconstruido .. comp_dict[id_char]
          else
            texto_reconstruido = texto_reconstruido .. " "
          end
        end
        if #texto_reconstruido > 0 then
          add(lista_notas, texto_reconstruido)
        end
      end
    end

    cargar_notas_cstore_12kb()
    modo_actual = 2 
  else
    modo_actual = 0 
  end
end



function actualizar_opciones_adicionales()
  if sub_btn_abierta then
    actualizar_subventana_botones()
    return
  end

  if aviso_plus_abierto then
    actualizar_aviso_alm_plus()
    return
  end

  if exp_abierta then
    actualizar_ventana_experimentales()
    return
  end

  if btnp(2) then
    config_cursor = config_cursor - 1
    if config_cursor < 1 then config_cursor = 9 end
  end
  if btnp(3) then
    config_cursor = config_cursor + 1
    if config_cursor > 9 then config_cursor = 1 end
  end

  config_scroll = config_scroll or 0
  if config_cursor <= config_scroll then
    config_scroll = config_cursor - 1
  elseif config_cursor > config_scroll + 5 then
    config_scroll = config_cursor - 5
  end

  if btnp(5) or stat(30) == 14 then
    config_abierta = false
    config_scroll = 0
    guardar_todo_en_sd()
    return
  end

  if config_cursor == 1 then
    if btnp(0) or btnp(1) then config_zoom = (config_zoom == 0) and 1 or 0 end
    
  elseif config_cursor == 2 then
    if btnp(0) then
      idioma_actual = idioma_actual - 1
      if idioma_actual < 1 then idioma_actual = 11 end
      anim_lang_x = -10
    end
    if btnp(1) then
      idioma_actual = idioma_actual + 1
      if idioma_actual > 11 then idioma_actual = 1 end
      anim_lang_x = 10
    end
    
  elseif config_cursor == 3 then
    if btnp(0) or btnp(1) then
      config_motivacion = (config_motivacion == 0) and 1 or 0
      if config_motivacion == 1 then estado_emocional = 4 cronometro_emocion = 0 end 
    end
    
  elseif config_cursor == 4 then
    if btnp(0) or btnp(1) then confirma_borrado = not confirma_borrado end
    
    if (btnp(4) or stat(30) == 13) and confirma_borrado then
      pcall(function()
        cartdata("xtree_notes_pro")
        for slot = 0, 63 do dset(slot, 0) end
        dset(66, 0)
        dset(67, 0)
      end)
      lista_notas = {}
      idioma_actual = 1
      perfil_sexo = 3
      idx_tema = 1
      config_zoom = 0
      config_motivacion = 0
      btn_teclado_modo = 0
      config_autocomp = 0
      config_alm_plus = 0
      config_exp_modo = 0
      config_pin_nota = 0
      config_exp_1mb = 0
      config_abierta = false
      config_scroll = 0
      modo_actual = 0 
      return
    end

  elseif config_cursor == 5 then
    if btnp(4) or stat(30) == 13 then
      sub_btn_abierta = true
      sub_btn_cursor = 1
      btn_teclado_temp = btn_teclado_modo
      ultimo_btn_reg = "esperando..."
      ultimo_btn_col = 5
      bloqueo_a = true
      anim_sub_y = 96
      return
    end

  elseif config_cursor == 6 then
    if btnp(0) or btnp(1) then
      config_autocomp = (config_autocomp == 0) and 1 or 0
    end

  elseif config_cursor == 7 then
    if btnp(0) or btnp(1) or btnp(4) or stat(30) == 13 then
      aviso_plus_abierto = true
      aviso_plus_cursor = 2
      bloqueo_a = true
      anim_sub_y = 96
      return
    end

  elseif config_cursor == 8 then
    if btnp(4) or stat(30) == 13 then
      exp_abierta = true
      exp_cursor = 1
      exp_temp_modo = config_exp_modo
      exp_temp_1mb = config_exp_1mb or 0
      if config_exp_modo > 0 or config_exp_1mb == 1 then
        exp_test_hecho = true
        exp_disp_cstore = (config_exp_modo == 1 or config_exp_modo == 3)
        exp_disp_printh = (config_exp_modo == 2 or config_exp_modo == 3)
        exp_disp_1mb = (config_exp_1mb == 1)
      else
        exp_test_hecho = false
        exp_disp_cstore = false
        exp_disp_printh = false
        exp_disp_1mb = false
      end
      bloqueo_a = true
      anim_sub_y = 96
      return
    end

  elseif config_cursor == 9 then
    if btnp(0) or btnp(1) or btnp(4) or stat(30) == 13 then
      config_pin_nota = (config_pin_nota == 1) and 0 or 1
    end
  end
end



function actualizar_aviso_alm_plus()
  if btnp(5) or stat(30) == 14 then
    aviso_plus_abierto = false
    bloqueo_a = false
    return
  end

  if btnp(0) or btnp(1) or btnp(2) or btnp(3) then
    aviso_plus_cursor = (aviso_plus_cursor == 1) and 2 or 1
  end

  if btn(4) or stat(30) == 13 then
    if not bloqueo_a then
      bloqueo_a = true
      if aviso_plus_cursor == 1 then
        lista_notas = {}
        config_alm_plus = (config_alm_plus == 0) and 1 or 0
        pcall(function()
          for s = 5, 125 do dset(s, 0) end
        end)
        guardar_todo_en_sd()
        aviso_texto = "ok!"
        aviso_timer = 35
        aviso_plus_abierto = false
        config_abierta = false
        config_scroll = 0
        cursor_menu = 1
        cooldown_teclado = 10
      else
        aviso_plus_abierto = false
      end
    end
  else
    bloqueo_a = false
  end
end


function ejecutar_test_hardware_experimental()
  exp_disp_cstore = false
  exp_disp_printh = false
  exp_disp_1mb = false

  pcall(function()
    if type(cstore) == "function" and type(poke) == "function" and type(peek) == "function" then
      local prev = peek(0x1000)
      poke(0x1000, 170)
      cstore(0x1000, 0x1000, 1)
      poke(0x1000, prev)
      exp_disp_cstore = true
    end
  end)

  pcall(function()
    if type(printh) == "function" then
      printh("test_ok", "xtree_test.tmp", true)
      exp_disp_printh = true
    end
  end)

  -- Test de bloques ampliados (66, 129 y 270) con restauracion condicional segura
  pcall(function()
    cartdata("xtree_notes_pro")
    local p66 = dget(66) or 0
    local p129 = dget(129) or 0
    local p270 = dget(270) or 0

    dset(66, 11122)
    dset(129, 22233)
    dset(270, 31144)

    local v66 = flr(dget(66) or 0)
    local v129 = flr(dget(129) or 0)
    local v270 = flr(dget(270) or 0)

    if v66 == 11122 and v129 == 22233 and v270 == 31144 then
      dset(66, p66)
      dset(129, p129)
      dset(270, p270)
      exp_disp_1mb = true
    end
  end)

  exp_test_hecho = true
end


function actualizar_ventana_experimentales()
  if bloqueo_a then
    if not btn(4) and not btnp(4) and stat(30) != 13 then
      bloqueo_a = false
    end
    return
  end

  if btnp(2) then
    exp_cursor = exp_cursor - 1
    if exp_cursor < 1 then exp_cursor = 6 end
  end
  if btnp(3) then
    exp_cursor = exp_cursor + 1
    if exp_cursor > 6 then exp_cursor = 1 end
  end

  if exp_cursor == 5 and btnp(1) then exp_cursor = 6 end
  if exp_cursor == 6 and btnp(0) then exp_cursor = 5 end

  local pulsa_a = btnp(4) or stat(30) == 13
  local pulsa_lr = btnp(0) or btnp(1)

  if exp_cursor == 1 then
    if pulsa_a then
      ejecutar_test_hardware_experimental()
      local c_ok = exp_disp_cstore and 1 or 0
      local p_ok = exp_disp_printh and 2 or 0
      exp_temp_modo = c_ok + p_ok
      exp_temp_1mb = exp_disp_1mb and 1 or 0
    end

  elseif exp_cursor == 2 then
    if exp_test_hecho and exp_disp_cstore and (pulsa_a or pulsa_lr) then
      local c_act = (exp_temp_modo == 1 or exp_temp_modo == 3)
      local p_act = (exp_temp_modo == 2 or exp_temp_modo == 3)
      c_act = not c_act
      exp_temp_modo = (c_act and 1 or 0) + (p_act and 2 or 0)
    end

  elseif exp_cursor == 3 then
    if exp_test_hecho and exp_disp_printh and (pulsa_a or pulsa_lr) then
      local c_act = (exp_temp_modo == 1 or exp_temp_modo == 3)
      local p_act = (exp_temp_modo == 2 or exp_temp_modo == 3)
      p_act = not p_act
      exp_temp_modo = (c_act and 1 or 0) + (p_act and 2 or 0)
    end

  elseif exp_cursor == 4 then
    -- Opcion 4: Activar/Desactivar CSData 1MB (400 notas / 2500 chars)
    if exp_test_hecho and exp_disp_1mb and (pulsa_a or pulsa_lr) then
      exp_temp_1mb = (exp_temp_1mb == 1) and 0 or 1
    end

  elseif exp_cursor == 5 then
    if pulsa_a then
      config_exp_modo = exp_temp_modo
      config_exp_1mb = exp_temp_1mb or 0
      if config_exp_1mb == 1 then
        config_alm_plus = 1
      else
        -- Si se desactiva 1MB, ajusta lista al limite normal sin perder las primeras 10
        while #lista_notas > total_notas_permitidas do
          deli(lista_notas, #lista_notas)
        end
        for i = 1, #lista_notas do
          if #lista_notas[i] > 120 then
            lista_notas[i] = sub(lista_notas[i], 1, 120)
          end
        end
      end
      guardar_todo_en_sd()
      exp_abierta = false
      bloqueo_a = true
      return
    end

  elseif exp_cursor == 6 or btnp(5) or stat(30) == 14 then
    if pulsa_a or btnp(5) or stat(30) == 14 then
      exp_abierta = false
      bloqueo_a = true
      return
    end
  end
end


function render_ventana_opciones_adicionales(c_display, c_btn_bse, c_btn_txt, c_txt_dis)
  anim_cfg_y = anim_cfg_y or 0
  if anim_cfg_y > 0 then anim_cfg_y = flr(anim_cfg_y * 0.55) end
  camera(0, -anim_cfg_y)

  local c_base = temas_naplica[idx_tema]
  if perfil_sexo == 1 then c_base = temas_hombre[idx_tema]
  elseif perfil_sexo == 2 then c_base = temas_mujer[idx_tema] end
  local k_fnd = 1
  local c_fondo = c_base[k_fnd]

  local t_config = {
    {"cfg. extras",  "zoom letra", "idioma/lang", "motivacion", "formatear", "si", "no", "b: salir/grv", "map/test btn", "autocomplet.", "alm. plus",     "func. experim.", "fijar nota #1"},
    {"extra cfgs",   "text zoom",  "lang/idioma", "motivation", "wipe clear", "yes","no", "b: exit/save", "btn map/test", "autocomplete", "storage plus", "exp. features", "pin note #1"},
    {"cfg. dodatk",  "zoom tekstu", "jezyk/lang", "motywacja",  "czyszczenie", "tak","nie","b: wyjdz/zap", "map/test btn", "autouzupeln.", "pamiec plus",  "funkcje eksp.", "przypnij #1"},
    {"dop. nastr",   "masshtab",   "yazik/lang",  "motivaciya", "ochistka",   "da", "net","b: vyhod/shran","test knopok",  "avtodopoln.",  "pamyat plus",  "eksp. funkcii", "zakrepit #1"},
    {"cfg. extras",  "zoom letra", "idioma/lang", "motivacao",  "formatar",   "sim","nao","b: sair/salv", "map/test btn", "autocomplet.", "armaz. plus",  "func. experim.", "fixar nota #1"},
    {"cfg. extra",   "zoom testo", "lingua/lang", "motivazione","formatta",   "si", "no", "b: esci/salv", "map/test btn", "autocomplet.", "memoria plus", "funz. sperim.", "fissa nota #1"},
    {"cfg. extras",  "zoom texte", "langue/lang", "motivation", "effacer to", "oui","non","b: sortir/grd", "map/test btn", "autocomplet.", "stock. plus",  "fonct. exper.", "epingler #1"},
    {"sono hoka",    "moji zoom",  "gengo/lang",  "douki zuke", "shokika",    "hai","iie","b: modoru/hoz", "btn map/test", "jidou hokan",  "hozon plus",   "jikken kinou",  "kotei memo #1"},
    {"geng duo she", "zi ti da xiao","yu yan/lang","ji li",       "qing chu",   "shi","fou","b: tui chu/bao","anjian ceshi", "zidong buquan","cunchu plus",  "shiyan gongn.", "zhiding #1"},
    {"gita seolt",   "geulja zoom","eoneo/lang",  "donggi buyeo","gongjang ch","ye", "ani","b: nagagi/jeo", "beoteun teseu","jadong wanseo","jeojang plus", "silheom gineu", "gojeong #1"},
    {"ek ayarlar",   "metin zoomu", "dil/lang",    "motivasyon", "sifirla",    "evet","hayir","b: cikis/kayd","tus test/ayar","otomatik tam.","depolama plus","deneysel oz.",  "notu sabitle"}
  }

  local m_data = t_config[idioma_actual]
  local k1, k2, k3, k4, k5, k6, k7, k8, k9, k10, k11, k12, k13 = 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13

  local function m3_box(x1, y1, x2, y2, col_bg, col_brd, col_outer, elev)
    if elev then
      line(x1 + 2, y2 + 1, x2 - 2, y2 + 1, 0)
    end
    rectfill(x1, y1, x2, y2, col_bg)
    if col_brd then
      rect(x1, y1, x2, y2, col_brd)
      pset(x1 + 1, y1 + 1, col_brd)
      pset(x2 - 1, y1 + 1, col_brd)
      pset(x1 + 1, y2 - 1, col_brd)
      pset(x2 - 1, y2 - 1, col_brd)
    end
    pset(x1, y1, col_outer) pset(x1 + 1, y1, col_outer) pset(x1, y1 + 1, col_outer)
    pset(x2, y1, col_outer) pset(x2 - 1, y1, col_outer) pset(x2, y1 + 1, col_outer)
    pset(x1, y2, col_outer) pset(x1 + 1, y2, col_outer) pset(x1, y2 - 1, col_outer)
    pset(x2, y2, col_outer) pset(x2 - 1, y2, col_outer) pset(x2, y2 - 1, col_outer)
  end

  sw_anim = sw_anim or {}
  local function m3_switch(x, y, on, col_outer, id_sw)
    local meta = on and 12 or 4
    local cur = sw_anim[id_sw]
    if cur == nil then cur = meta end
    if cur < meta then
      cur = min(meta, cur + 2)
    elseif cur > meta then
      cur = max(meta, cur - 2)
    end
    sw_anim[id_sw] = cur

    local c_trk = on and 3 or c_fondo
    local c_brd = on and 11 or c_btn_bse
    m3_box(x, y, x + 16, y + 8, c_trk, c_brd, col_outer, false)
    circfill(x + cur, y + 4, 2, on and 11 or c_txt_dis)
    if on and cur >= 11 then pset(x + cur, y + 4, 7) end
  end

  local function dibujar_icono_m3(tipo, ix, iy, col_fg)
    if tipo == 1 then
      rect(ix + 1, iy + 1, ix + 4, iy + 4, col_fg)
      pset(ix + 5, iy + 5, col_fg) pset(ix + 6, iy + 6, col_fg)
    elseif tipo == 2 then
      rect(ix + 1, iy + 1, ix + 5, iy + 5, col_fg)
      line(ix + 3, iy + 1, ix + 3, iy + 5, col_fg)
      line(ix + 1, iy + 3, ix + 5, iy + 3, col_fg)
    elseif tipo == 3 then
      pset(ix + 2, iy + 2, col_fg) pset(ix + 4, iy + 2, col_fg)
      line(ix + 1, iy + 3, ix + 5, iy + 3, col_fg)
      line(ix + 2, iy + 4, ix + 4, iy + 4, col_fg)
      pset(ix + 3, iy + 5, col_fg)
    elseif tipo == 4 then
      line(ix + 1, iy + 2, ix + 5, iy + 2, col_fg)
      pset(ix + 3, iy + 1, col_fg)
      rect(ix + 2, iy + 3, ix + 4, iy + 5, col_fg)
    elseif tipo == 5 then
      line(ix + 3, iy + 1, ix + 3, iy + 5, col_fg)
      line(ix + 1, iy + 3, ix + 5, iy + 3, col_fg)
    elseif tipo == 6 then
      line(ix + 1, iy + 2, ix + 5, iy + 2, col_fg)
      line(ix + 1, iy + 4, ix + 4, iy + 4, col_fg)
      pset(ix + 5, iy + 5, col_fg)
    elseif tipo == 7 then
      rectfill(ix + 2, iy + 1, ix + 5, iy + 5, col_fg)
      pset(ix + 2, iy + 1, c_display)
    elseif tipo == 8 then
      line(ix + 3, iy + 1, ix + 3, iy + 3, col_fg)
      line(ix + 2, iy + 4, ix + 4, iy + 4, col_fg)
      line(ix + 1, iy + 5, ix + 5, iy + 5, col_fg)
    elseif tipo == 9 then
      -- Chincheta (Pin Note)
      line(ix + 2, iy + 1, ix + 4, iy + 1, col_fg)
      rectfill(ix + 1, iy + 2, ix + 5, iy + 3, col_fg)
      line(ix + 3, iy + 4, ix + 3, iy + 5, col_fg)
    end
  end

  cls(c_fondo)

  -- Top App Bar
  rectfill(0, 0, 127, 15, c_display)
  line(0, 16, 127, 16, c_btn_bse)
  circ(9, 8, 3, c_btn_bse)
  circfill(9, 8, 1, c_btn_txt)
  print(m_data[k1], 16, 5, c_txt_dis)

  m3_box(99, 2, 124, 13, c_fondo, c_btn_bse, c_display, false)
  print(config_cursor .. "/9", 105, 5, c_btn_txt)

  local scr4 = 0
  if config_cursor > 4 then scr4 = config_cursor - 4 end
  local slot_objetivo = config_cursor - scr4
  local y_objetivo = 19 + (slot_objetivo - 1) * 23

  sel_visual_y = sel_visual_y or y_objetivo
  local diff_y = y_objetivo - sel_visual_y
  if abs(diff_y) <= 1 then
    sel_visual_y = y_objetivo
  else
    sel_visual_y = sel_visual_y + flr(diff_y * 0.45)
  end

  anim_lang_x = anim_lang_x or 0
  if anim_lang_x > 0 then
    anim_lang_x = max(0, anim_lang_x - 2)
  elseif anim_lang_x < 0 then
    anim_lang_x = min(0, anim_lang_x + 2)
  end

  for slot_vis = 1, 4 do
    local cy = 19 + (slot_vis - 1) * 23
    m3_box(4, cy, 118, cy + 19, c_display, c_btn_bse, c_fondo, false)
  end

  local sy_anim = flr(sel_visual_y)
  m3_box(4, sy_anim, 118, sy_anim + 19, c_btn_bse, c_btn_txt, c_fondo, true)
  rectfill(6, sy_anim + 4, 7, sy_anim + 15, c_btn_txt)

  for slot_vis = 1, 4 do
    local idx_op = scr4 + slot_vis
    local cy = 19 + (slot_vis - 1) * 23
    local sel = (config_cursor == idx_op and abs(y_objetivo - sy_anim) <= 4)

    local col_card_bg = sel and c_btn_bse or c_display
    local col_lbl = sel and c_btn_txt or c_txt_dis
    local ly_txt = cy + 7

    local col_ico_bg = sel and c_display or c_fondo
    local col_ico_fg = sel and c_txt_dis or c_btn_txt
    if idx_op == 4 then col_ico_fg = 8 end
    if idx_op == 9 then col_ico_fg = 10 end
    m3_box(10, cy + 4, 19, cy + 15, col_ico_bg, nil, col_card_bg, false)
    dibujar_icono_m3(idx_op, 11, cy + 6, col_ico_fg)

    if idx_op == 1 then
      print(m_data[k2], 23, ly_txt, col_lbl)
      m3_switch(96, cy + 5, config_zoom == 1, col_card_bg, 1)

    elseif idx_op == 2 then
      print(m_data[k3], 23, ly_txt, col_lbl)
      m3_box(89, cy + 4, 114, cy + 15, col_ico_bg, sel and c_btn_txt or c_btn_bse, col_card_bg, false)
      pset(92, cy + 9, col_ico_fg) pset(93, cy + 8, col_ico_fg) pset(93, cy + 10, col_ico_fg)
      pset(111, cy + 9, col_ico_fg) pset(110, cy + 8, col_ico_fg) pset(110, cy + 10, col_ico_fg)
      clip(95, cy + 5, 14, 9)
      print(codigos_idioma[idioma_actual], 98 + anim_lang_x, ly_txt, col_ico_fg)
      clip()

    elseif idx_op == 3 then
      print(m_data[k4], 23, ly_txt, col_lbl)
      m3_switch(96, cy + 5, config_motivacion == 1, col_card_bg, 3)
    elseif idx_op == 4 then
      print(m_data[k5], 23, ly_txt, sel and c_btn_txt or 8)
      if confirma_borrado then
        m3_box(91, cy + 4, 114, cy + 15, 8, 7, col_card_bg, false)
        print(m_data[k6], 98, ly_txt, 7)
      else
        m3_box(91, cy + 4, 114, cy + 15, col_ico_bg, c_btn_bse, col_card_bg, false)
        print(m_data[k7], 98, ly_txt, col_ico_fg)
      end

    elseif idx_op == 5 then
      print(m_data[k9], 23, ly_txt, col_lbl)
      m3_box(95, cy + 4, 114, cy + 15, col_ico_bg, sel and c_btn_txt or c_btn_bse, col_card_bg, false)
      pset(102, cy + 8, col_ico_fg) pset(103, cy + 9, col_ico_fg) pset(102, cy + 10, col_ico_fg)
      pset(106, cy + 8, col_ico_fg) pset(107, cy + 9, col_ico_fg) pset(106, cy + 10, col_ico_fg)

    elseif idx_op == 6 then
      print(m_data[k10], 23, ly_txt, col_lbl)
      m3_switch(96, cy + 5, config_autocomp == 1, col_card_bg, 6)

    elseif idx_op == 7 then
      print(m_data[k11], 23, ly_txt, col_lbl)
      m3_switch(96, cy + 5, config_alm_plus == 1, col_card_bg, 7)

    elseif idx_op == 8 then
      print(m_data[k12], 23, ly_txt, col_lbl)
      m3_box(95, cy + 4, 114, cy + 15, col_ico_bg, sel and c_btn_txt or c_btn_bse, col_card_bg, false)
      pset(102, cy + 8, col_ico_fg) pset(103, cy + 9, col_ico_fg) pset(102, cy + 10, col_ico_fg)
      pset(106, cy + 8, col_ico_fg) pset(107, cy + 9, col_ico_fg) pset(106, cy + 10, col_ico_fg)

    elseif idx_op == 9 then
      print(m_data[k13], 23, ly_txt, col_lbl)
      m3_switch(96, cy + 5, config_pin_nota == 1, col_card_bg, 9)
    end
  end

  -- 4. BARRA DE SCROLL VERTICAL CON MOVIMIENTO SUAVE (9 opciones -> divisor 8)
  rectfill(122, 20, 124, 109, c_display)
  local thumb_h = 24
  local thumb_meta = 20 + flr(((config_cursor - 1) / 8) * (89 - thumb_h))
  thumb_vis_y = thumb_vis_y or thumb_meta
  thumb_vis_y = thumb_vis_y + flr((thumb_meta - thumb_vis_y) * 0.45)
  if abs(thumb_meta - thumb_vis_y) <= 1 then thumb_vis_y = thumb_meta end
  rectfill(122, thumb_vis_y, 124, thumb_vis_y + thumb_h, c_btn_txt)

  -- 5. BOTTOM ACTION BAR ELEVADA
  rectfill(0, 114, 127, 127, c_display)
  line(0, 114, 127, 114, c_btn_bse)
  local px_pie = 64 - (#m_data[k8] * 2)
  print(m_data[k8], px_pie, 118, c_txt_dis)

  camera()

  -- 6. TRANSICION MATERIAL SLIDE-UP PARA SUBVENTANAS
  if sub_btn_abierta or aviso_plus_abierto or exp_abierta then
    anim_sub_y = anim_sub_y or 0
    if anim_sub_y > 0 then
      anim_sub_y = flr(anim_sub_y * 0.55)
    end
    camera(0, -anim_sub_y)

    if sub_btn_abierta then
      render_subventana_botones(c_display, c_btn_bse, c_btn_txt, c_txt_dis)
    end

    if aviso_plus_abierto then
      render_aviso_alm_plus()
    end

    if exp_abierta then
      render_ventana_experimentales(c_display, c_btn_bse, c_btn_txt, c_txt_dis)
    end

    camera()
  end
end


function render_ventana_experimentales(c_display, c_btn_bse, c_btn_txt, c_txt_dis)
  local t_exp = {
    {"func. experim.", "ejecutar test",  "alm. 12kb cart", "exportar .txt", "guardar",  "cancelar", "bloq", "no disp.", "csdata 1mb"},
    {"exp. features",  "run hardware test","12kb cart save","export .txt",   "save",     "cancel",   "lock", "unavail.", "csdata 1mb"},
    {"funkcje eksp.",  "uruchom test",   "pamiec 12kb",    "eksport .txt",  "zapisz",   "anuluj",   "blok", "niedost.", "csdata 1mb"},
    {"eksp. funkcii",  "zapustit test",  "pamyat 12kb",    "eksport .txt",  "sohranit", "otmena",   "blok", "nedost.",  "csdata 1mb"},
    {"func. experim.", "executar test",  "armaz. 12kb",    "exportar .txt", "salvar",   "cancelar", "bloq", "indisp.",  "csdata 1mb"},
    {"funz. sperim.",  "esegui test",    "memoria 12kb",   "esporta .txt",  "salva",    "annulla",  "bloc", "non disp.","csdata 1mb"},
    {"fonct. exper.",  "lancer le test", "stock. 12kb",    "exporter .txt", "garder",   "annuler",  "bloq", "indisp.",  "csdata 1mb"},
    {"jikken kinou",   "tesuto jikkou",  "12kb hozon",     ".txt shutsury.", "hozon",    "chuushi",  "lock", "fuka",     "csdata 1mb"},
    {"shiyan gongn.",  "yunxing ceshi",  "12kb cunchu",    "daochu .txt",   "baocun",   "quxiao",   "suo",  "bukeyong", "csdata 1mb"},
    {"silheom gineu",  "teseuteu silh.", "12kb jeojang",   ".txt naebon.",  "jeojang",  "chwiso",   "jamg", "bulga",    "csdata 1mb"},
    {"deneysel oz.",   "testi calistir", "12kb depolama",  ".txt aktar",    "kaydet",   "iptal",    "kilit","yok",      "csdata 1mb"}
  }

  local e_data = t_exp[idioma_actual]
  local j1, j2, j3, j4, j5, j6, j7, j8, j9 = 1, 2, 3, 4, 5, 6, 7, 8, 9
  local ex, ey, ew, eh = 6, 8, 116, 112

  local function box_exp(x1, y1, x2, y2, bg, brd, out)
    rectfill(x1, y1, x2, y2, bg)
    if brd then rect(x1, y1, x2, y2, brd) end
    pset(x1, y1, out) pset(x2, y1, out)
    pset(x1, y2, out) pset(x2, y2, out)
  end

  local function sw_exp(sx, sy, on)
    box_exp(sx, sy, sx + 14, sy + 6, on and 3 or 0, on and 11 or 5, 1)
    circfill(sx + (on and 10 or 4), sy + 3, 2, on and 11 or 6)
  end

  box_exp(ex, ey, ex + ew, ey + eh, 1, 14, 0)
  rectfill(ex + 2, ey + 2, ex + ew - 2, ey + 11, c_display)
  print(e_data[j1], ex + 6, ey + 4, 7)

  -- Fila 1: Ejecutar Test
  local y1 = ey + 15
  if exp_cursor == 1 then
    box_exp(ex + 5, y1 - 2, ex + ew - 5, y1 + 8, 11, 7, 1)
    print(e_data[j2], ex + 10, y1, 0)
  else
    box_exp(ex + 5, y1 - 2, ex + ew - 5, y1 + 8, 0, 11, 1)
    print(e_data[j2], ex + 10, y1, 11)
  end

  -- Fila 2: Alm 12KB Cart
  local y2 = ey + 31
  local c_act = (exp_temp_modo == 1 or exp_temp_modo == 3)
  if exp_cursor == 2 then rectfill(ex + 4, y2 - 2, ex + ew - 4, y2 + 8, c_btn_bse) end
  print(e_data[j3], ex + 6, y2, exp_cursor == 2 and c_btn_txt or (exp_test_hecho and 7 or 5))
  if not exp_test_hecho then
    print("[" .. e_data[j7] .. "]", ex + 82, y2, 8)
  elseif not exp_disp_cstore then
    print(e_data[j8], ex + 78, y2, 8)
  else
    sw_exp(ex + 94, y2 - 1, c_act)
  end

  -- Fila 3: Exportar .txt
  local y3 = ey + 45
  local p_act = (exp_temp_modo == 2 or exp_temp_modo == 3)
  if exp_cursor == 3 then rectfill(ex + 4, y3 - 2, ex + ew - 4, y3 + 8, c_btn_bse) end
  print(e_data[j4], ex + 6, y3, exp_cursor == 3 and c_btn_txt or (exp_test_hecho and 7 or 5))
  if not exp_test_hecho then
    print("[" .. e_data[j7] .. "]", ex + 82, y3, 8)
  elseif not exp_disp_printh then
    print(e_data[j8], ex + 78, y3, 8)
  else
    sw_exp(ex + 94, y3 - 1, p_act)
  end

  -- Fila 4: CSData 1MB (Bloques 66, 129, 270 -> 400 notas / 2500c)
  local y4 = ey + 59
  local m1_act = (exp_temp_1mb == 1)
  if exp_cursor == 4 then rectfill(ex + 4, y4 - 2, ex + ew - 4, y4 + 8, c_btn_bse) end
  print(e_data[j9], ex + 6, y4, exp_cursor == 4 and c_btn_txt or (exp_test_hecho and 10 or 5))
  if not exp_test_hecho then
    print("[" .. e_data[j7] .. "]", ex + 82, y4, 8)
  elseif not exp_disp_1mb then
    print(e_data[j8], ex + 78, y4, 8)
  else
    sw_exp(ex + 94, y4 - 1, m1_act)
  end

  -- Botones Guardar / Cancelar
  line(ex + 4, ey + 72, ex + ew - 4, ey + 72, 5)
  local y_btn = ey + 77

  local gx = ex + 31 - (#e_data[j5] * 2)
  if exp_cursor == 5 then
    box_exp(ex + 8, y_btn, ex + 54, y_btn + 11, 11, 7, 1)
    print(e_data[j5], gx, y_btn + 3, 0)
  else
    box_exp(ex + 8, y_btn, ex + 54, y_btn + 11, 0, 3, 1)
    print(e_data[j5], gx, y_btn + 3, 11)
  end

  local cx = ex + 85 - (#e_data[j6] * 2)
  if exp_cursor == 6 then
    box_exp(ex + 62, y_btn, ex + 108, y_btn + 11, 8, 7, 1)
    print(e_data[j6], cx, y_btn + 3, 7)
  else
    box_exp(ex + 62, y_btn, ex + 108, y_btn + 11, 0, 2, 1)
    print(e_data[j6], cx, y_btn + 3, 8)
  end

  local t_pie_ok = {
    "test ok - a: sel", "test ok - a: sel", "test ok - a: wyb", "test ok - a: vyb", "test ok - a: sel",
    "test ok - a: sel", "test ok - a: sel", "test ok - a: sen", "ceshi ok - a: xuan","teseu ok - a: seon","test ok - a: sec"
  }
  local t_pie_no = {
    "ejecuta test antes", "run test first", "najpierw test", "snachala test", "execute o test",
    "esegui il test", "lancer le test", "saki ni tesuto", "xian yunxing ceshi", "meonjeo teseuteu", "once testi yap"
  }
  local est_txt = exp_test_hecho and t_pie_ok[idioma_actual] or t_pie_no[idioma_actual]
  local px_est = ex + flr((ew - (#est_txt * 4)) / 2)
  print(est_txt, px_est, ey + 96, exp_test_hecho and 11 or 6)
end


function render_aviso_alm_plus()
  local t_aviso = {
    {"atencion!", "las notas previas", "dejaran de verse", "y se borraran.", "aceptar", "cancelar"},
    {"warning!",  "previous notes",    "will no longer be", "visible & erased.", "accept", "cancel"},
    {"uwaga!",    "poprzednie notatki","przestana byc",     "widoczne/usuniete.","akceptuj","anuluj"},
    {"vnimanie!", "starye zametki",    "budut nedostupny",  "i udalyatsya.",    "prinyat", "otmena"},
    {"atencao!",  "as notas antigas",  "deixarao de ser",   "vistas e apagadas.","aceitar", "cancelar"},
    {"attenz.!",  "le note precedenti","non saranno piu",   "visibili/cancell.","accetta", "annulla"},
    {"attention!","les notes actuelles","ne seront plus",    "visibles/effacees.","accepter","annuler"},
    {"chuui!",    "ima made no memo",  "wa mienaku nari",   "sakujo saremasu.", "doui",    "chuushi"},
    {"jinggao!",  "zhiqian de biji",   "jiang wufa xianshi","bing bei shanchu.","queding", "quxiao"},
    {"juui!",     "ijeon memoneun",    "boiji anhge doemyeo","sakje doemnida.",  "surok",   "chwiso"},
    {"dikkat!",   "onceki notlar",     "gorunmeyecek ve",   "silinecektir.",    "kabul",   "iptal"}
  }

  local a_data = t_aviso[idioma_actual]
  local p1, p2, p3, p4, p5, p6 = 1, 2, 3, 4, 5, 6
  local ax, ay, aw, ah = 10, 26, 108, 76

  md_card(ax, ay, ax + aw, ay + ah, 1, 8, 0)
  rectfill(ax + 2, ay + 2, ax + aw - 2, ay + 11, 8)
  print(a_data[p1], ax + 6, ay + 4, 7)

  print(a_data[p2], ax + 6, ay + 18, 7)
  print(a_data[p3], ax + 6, ay + 27, 7)
  print(a_data[p4], ax + 6, ay + 36, 10)

  local y_btn = ay + 53
  local c1_x = ax + 29 - (#a_data[p5] * 2)
  if aviso_plus_cursor == 1 then
    md_card(ax + 6, y_btn, ax + 52, y_btn + 11, 8, 7, 0)
    print(a_data[p5], c1_x, y_btn + 3, 7)
  else
    md_card(ax + 6, y_btn, ax + 52, y_btn + 11, 0, 8, nil)
    print(a_data[p5], c1_x, y_btn + 3, 8)
  end

  local c2_x = ax + 79 - (#a_data[p6] * 2)
  if aviso_plus_cursor == 2 then
    md_card(ax + 56, y_btn, ax + 102, y_btn + 11, 11, 7, 0)
    print(a_data[p6], c2_x, y_btn + 3, 0)
  else
    md_card(ax + 56, y_btn, ax + 102, y_btn + 11, 0, 3, nil)
    print(a_data[p6], c2_x, y_btn + 3, 11)
  end
end

-- =========================================================
-- LÓGICA DE SUBVENTANA: MAPEO Y TESTEO TÉCNICO DE BOTONES
-- =========================================================
function actualizar_subventana_botones()
  -- 1. Botón de retroceso por defecto (B) garantiza salida limpia sin guardar cambios
  if btnp(5) or stat(30) == 14 then
    sub_btn_abierta = false
    bloqueo_a = false
    return
  end

  -- 2. Detector técnico en tiempo real de pulsaciones para reporte visual
  if btn(0) then ultimo_btn_reg = "p1:izq (id:0)" ultimo_btn_col = 12 end
  if btn(1) then ultimo_btn_reg = "p1:der (id:1)" ultimo_btn_col = 12 end
  if btn(2) then ultimo_btn_reg = "p1:arr (id:2)" ultimo_btn_col = 12 end
  if btn(3) then ultimo_btn_reg = "p1:aba (id:3)" ultimo_btn_col = 12 end
  if btn(4) then ultimo_btn_reg = "p1:btn a (id:4)" ultimo_btn_col = 11 end
  if btn(0, 1) then ultimo_btn_reg = "p2:izq (id:0,1)" ultimo_btn_col = 10 end
  if btn(1, 1) then ultimo_btn_reg = "p2:der (id:1,1)" ultimo_btn_col = 10 end
  if btn(2, 1) then ultimo_btn_reg = "p2:sel/u (id:2,1)" ultimo_btn_col = 9 end
  if btn(3, 1) then ultimo_btn_reg = "p2:str/d (id:3,1)" ultimo_btn_col = 9 end
  if btn(4, 1) then ultimo_btn_reg = "p2:l1/x (id:4,1)" ultimo_btn_col = 14 end
  if btn(5, 1) then ultimo_btn_reg = "p2:r1/y (id:5,1)" ultimo_btn_col = 14 end

  -- 3. Navegación vertical: 1 = selector combo, 2 = fila de botones [aplicar / default / rechazar]
  if btnp(2) or btnp(3) then
    if sub_btn_cursor == 1 then
      sub_btn_cursor = 2
    else
      sub_btn_cursor = 1
    end
  end

  -- Cambiar asignación de botón con Izquierda / Derecha en la fila 1 (0 = default, 1..4 = combos)
  if sub_btn_cursor == 1 then
    if btnp(0) then
      btn_teclado_temp = btn_teclado_temp - 1
      if btn_teclado_temp < 0 then btn_teclado_temp = 4 end
    end
    if btnp(1) then
      btn_teclado_temp = btn_teclado_temp + 1
      if btn_teclado_temp > 4 then btn_teclado_temp = 0 end
    end
  else
    -- Navegación horizontal entre [aplicar] (2), [default] (3) y [rechazar] (4)
    if btnp(0) then
      sub_btn_cursor = sub_btn_cursor - 1
      if sub_btn_cursor < 2 then sub_btn_cursor = 4 end
    end
    if btnp(1) then
      sub_btn_cursor = sub_btn_cursor + 1
      if sub_btn_cursor > 4 then sub_btn_cursor = 2 end
    end
  end

  -- 4. Confirmación con botón A (respetando bloqueo_a de entrada)
  if btn(4) or stat(30) == 13 then
    if not bloqueo_a then
      bloqueo_a = true
      if sub_btn_cursor == 2 then
        -- APLICAR: Guarda la selección en RAM y en Slot 4 de SD
        btn_teclado_modo = btn_teclado_temp
        guardar_todo_en_sd()
        aviso_texto = textos_sistema[idioma_actual][13] .. "!"
        aviso_timer = 35
        sub_btn_abierta = false
      elseif sub_btn_cursor == 3 then
        -- DEFAULT: Restaura el teclado a modo fábrica (0) y lo guarda sin borrar nada más
        btn_teclado_temp = 0
        btn_teclado_modo = 0
        guardar_todo_en_sd()
        aviso_texto = "default ok!"
        aviso_timer = 35
        sub_btn_abierta = false
      elseif sub_btn_cursor == 4 then
        -- RECHAZAR: Descarta cambios temporales y vuelve sin alterar lo guardado
        sub_btn_abierta = false
      end
    end
  else
    bloqueo_a = false
  end
end

function render_subventana_botones(c_display, c_btn_bse, c_btn_txt, c_txt_dis)
  local t_sub_btn = {
    {"test & map btn", "tecla abc/123:", "monitor pulsac.:", "aplicar",  "rechazar", "b: volver sin grv"},
    {"btn map & test", "abc/123 key:",   "input monitor:",   "apply",    "reject",   "b: exit no save"},
    {"map/test przy.", "klaw. abc/123:", "monitor przyc.:",  "zastosuj", "odrzuc",   "b: wyjdz bez zap"},
    {"test i karta",   "knopka abc/123:","monitor nazhat.:", "primenit", "otmenit",  "b: vyhod bez shr"},
    {"map/test botoes","tecla abc/123:", "monitor teclas:",  "aplicar",  "rejeitar", "b: sair sem salv"},
    {"map/test tasti", "tasto abc/123:", "monitor tasti:",   "applica",  "rifiuta",  "b: esci senza slv"},
    {"map/test bout.", "touche abc/123:","moniteur touch.:", "appliquer","rejeter",  "b: sortir ss grd"},
    {"btn map & test", "abc/123 key:",   "nyuuryoku test:",  "tekiyou",  "kyohi",    "b: hozon sezu mod"},
    {"anjian ceshi",   "abc/123 jian:",  "anjian jiankong:", "yingyong", "jujue",    "b: bu baocun tui"},
    {"beoteun teseu",  "abc/123 ki:",    "ipryeok moniteo:", "jeokyong", "geobu",    "b: jeojang anham"},
    {"tus test/ayar",  "abc/123 tusu:",  "tus monitoru:",    "uygula",   "reddet",   "b: kaydetsiz cik"}
  }

  local t_nombres_map = {
    {"defecto", "b+arr",   "b+aba",   "b+izq",    "b+der"},
    {"default", "b+up",    "b+down",  "b+left",   "b+right"},
    {"domysl.", "b+gora",  "b+dol",   "b+lewo",   "b+prawo"},
    {"umolch.", "b+vverh", "b+vniz",  "b+levo",   "b+pravo"},
    {"padrao",  "b+cima",  "b+baixo", "b+esq",    "b+dir"},
    {"default", "b+su",    "b+giu",   "b+sin",    "b+des"},
    {"defaut",  "b+haut",  "b+bas",   "b+gauche", "b+droite"},
    {"kihon",   "b+ue",    "b+shita", "b+hidari", "b+migi"},
    {"moren",   "b+shang", "b+xia",   "b+zuo",    "b+you"},
    {"gibon",   "b+wi",    "b+arae",  "b+oen",    "b+oreun"},
    {"varsay.", "b+ust",   "b+alt",   "b+sol",    "b+sag"}
  }

  local s_data = t_sub_btn[idioma_actual]
  local nombres_map = t_nombres_map[idioma_actual]
  local j1, j2, j3, j4, j5, j6 = 1, 2, 3, 4, 5, 6
  local sx, sy, sw, sh = 6, 10, 116, 108

  md_card(sx, sy, sx + sw, sy + sh, 1, 11, 0)
  rectfill(sx + 2, sy + 2, sx + sw - 2, sy + 11, c_display)
  print(s_data[j1], sx + 6, sy + 4, 7)

  local y_map = sy + 16
  if sub_btn_cursor == 1 then
    md_card(sx + 4, y_map - 2, sx + sw - 4, y_map + 13, c_btn_bse, 11, nil)
  else
    md_card(sx + 4, y_map - 2, sx + sw - 4, y_map + 13, 0, 5, nil)
  end
  print(s_data[j2], sx + 7, y_map, sub_btn_cursor == 1 and c_btn_txt or 6)

  local idx_map = btn_teclado_temp + 1
  local txt_combo = "< " .. nombres_map[idx_map] .. " >"
  local cx_combo = (sx + sw - 6) - (#txt_combo * 4)
  print(txt_combo, cx_combo, y_map + 6, 10)

  local y_tst = sy + 34
  md_card(sx + 4, y_tst, sx + sw - 4, y_tst + 46, 0, 5, nil)
  print(s_data[j3], sx + 7, y_tst + 3, 7)

  local function caja_btn(bx, by, txt, activo, col_on)
    rectfill(bx, by, bx + 15, by + 8, activo and col_on or 1)
    pset(bx, by, 0) pset(bx + 15, by, 0) pset(bx, by + 8, 0) pset(bx + 15, by + 8, 0)
    print(txt, bx + 2, by + 2, activo and 0 or 5)
  end

  caja_btn(sx + 7,  y_tst + 12, "izq", btn(0), 12)
  caja_btn(sx + 25, y_tst + 12, "der", btn(1), 12)
  caja_btn(sx + 43, y_tst + 12, "arr", btn(2), 12)
  caja_btn(sx + 61, y_tst + 12, "aba", btn(3), 12)
  caja_btn(sx + 79, y_tst + 12, " a ", btn(4), 11)
  caja_btn(sx + 97, y_tst + 12, "b:x", false, 8)

  caja_btn(sx + 7,  y_tst + 23, "l1 ", btn(4, 1), 14)
  caja_btn(sx + 25, y_tst + 23, "r1 ", btn(5, 1), 14)
  caja_btn(sx + 43, y_tst + 23, "sel", btn(2, 1), 9)
  caja_btn(sx + 61, y_tst + 23, "str", btn(3, 1), 9)
  caja_btn(sx + 79, y_tst + 23, "p2l", btn(0, 1), 10)
  caja_btn(sx + 97, y_tst + 23, "p2r", btn(1, 1), 10)

  print("reg: " .. ultimo_btn_reg, sx + 7, y_tst + 36, ultimo_btn_col)

  local y_acc = sy + 85

  local lbl_apl = sub(s_data[j4], 1, 7)
  local ax1 = sx + 22 - (#lbl_apl * 2)
  if sub_btn_cursor == 2 then
    md_card(sx + 4, y_acc, sx + 39, y_acc + 10, 11, 7, 0)
    print(lbl_apl, ax1, y_acc + 2, 0)
  else
    md_card(sx + 4, y_acc, sx + 39, y_acc + 10, 0, 3, nil)
    print(lbl_apl, ax1, y_acc + 2, 11)
  end

  local lbl_def = sub(nombres_map[j1], 1, 7)
  local dx1 = sx + 58 - (#lbl_def * 2)
  if sub_btn_cursor == 3 then
    md_card(sx + 41, y_acc, sx + 75, y_acc + 10, 10, 7, 0)
    print(lbl_def, dx1, y_acc + 2, 0)
  else
    md_card(sx + 41, y_acc, sx + 75, y_acc + 10, 0, 9, nil)
    print(lbl_def, dx1, y_acc + 2, 10)
  end

  local lbl_rec = sub(s_data[j5], 1, 7)
  local rx1 = sx + 94 - (#lbl_rec * 2)
  if sub_btn_cursor == 4 then
    md_card(sx + 77, y_acc, sx + 112, y_acc + 10, 8, 7, 0)
    print(lbl_rec, rx1, y_acc + 2, 7)
  else
    md_card(sx + 77, y_acc, sx + 112, y_acc + 10, 0, 2, nil)
    print(lbl_rec, rx1, y_acc + 2, 8)
  end

  local px = 64 - (#s_data[j6] * 2)
  print(s_data[j6], px, sy + 99, 6)
end
