@regresion
Feature: Automatizar el backend Pet Store modulo Users
  Background:
    * url apiPetStore
    * def jsonCrearUsuario = read('classpath:archivosJson/userjson/crearUsuario.json')
    * def jsonCrearUsuarios = read('classpath:archivosJson/userjson/crearUsuarios.json')

  @TEST-1 @happypath @CrearUsuario
  Scenario: Validar la creacion de un nuevo usuario en Pet Store - OK

    Given path 'user'
    And request jsonCrearUsuario
    When method post
    Then status 200
    And print response

  @TEST-2 @happypath @RegistrarUnArraydeUsuarios
  Scenario: Validar la creacion de muchos usuarios con array en Pet Store - OK

    Given path 'user/createWithArray'
    * set jsonCrearUsuarios[0].id = 880
    * set jsonCrearUsuarios[0].username = "NuevoUser0"
    * set jsonCrearUsuarios[1].id = 881
    * set jsonCrearUsuarios[1].username = "NuevoUser1"
    And request jsonCrearUsuarios
    When method post
    Then status 200
    And print response


  @TEST-3 @happypath @RegistrarUnListadeUsuarios
  Scenario: Validar la creacion de muchos usuarios con lista en Pet Store - OK

    Given path 'user/createWithList'
    * set jsonCrearUsuarios[0].id = 882
    * set jsonCrearUsuarios[0].username = "NuevoUser2"
    * set jsonCrearUsuarios[1].id = 883
    * set jsonCrearUsuarios[1].username = "NuevoUser3"
    And request jsonCrearUsuarios
    When method post
    Then status 200
    And print response

  @TEST-4 @happypath @RegistrarUsuariosMasivo
  Scenario Outline: Validar la creacion de usuarios usando <endpoint> - OK
    Given path 'user', '<endpoint>'
    * set jsonCrearUsuarios[0].id = <id1>
    * set jsonCrearUsuarios[1].id = <id2>
    And request jsonCrearUsuarios
    When method post
    Then status 200

    Examples:

      | endpoint        | id1 | id2 |
      | createWithArray | 880 | 881 |
      | createWithList  | 882 | 883 |

  @TEST-5 @happypath @MostrarUsuarioPorUserName
  Scenario: Mostrar un usuario por su username en Pet Store - OK
    Given path 'user', 'Usuario201'
    When  method get
    Then status 200
    And match response.username == 'Usuario201'
    And print response

  @TEST-6 @happypath @ActualizarUnUsuario
  Scenario: Verificar la actualizacion de un usuario por username en Pet Store - OK

    Given path 'user', 'Usuario201'
    * set jsonCrearUsuario.id = 834
    * set jsonCrearUsuario.username = 'Usuario201'
    * set jsonCrearUsuario.firstName = 'NombreActualizado'
    * set jsonCrearUsuario.lastName = 'ApellidoActualizado'
    * set jsonCrearUsuario.email = 'correoNuevo'
    And request jsonCrearUsuario
    When method put
    Then status 200
    And print response

  @TEST-7 @happypath @EliminarUsuario
  Scenario: Verificar la eliminacion de un usuario por userName en Pet Store - OK
    Given path 'user', 'Usuario201'
    When method delete
    Then status 200
    And print response

  @TEST-8 @happypath @InciarSesion
  Scenario: Verificar el inicio de sesion con usuario y contraseña validos en Pet Store - OK
    Given path 'user/login'
    And param username = 'Usuario201'
    And param password = 'string'
    When method get
    Then status 200
    And print response

  @TEST-9 @happypath @CerrarSesion
  Scenario: Verificar el cierre de sesion correctamente en Pet Store - OK
    Given path 'user/logout'
    When method get
    Then status 200
    And print response

  @TEST-10 @happypath @CrearUsuarioStatusActivo
  Scenario: Verificar la creacion de usuario con estado activo en Pet Store - OK

    Given path 'user'
    * set jsonCrearUsuario.userStatus = 1
    And request jsonCrearUsuario
    When method post
    Then status 200
    And print response

  @TEST-11 @happypath @ActualizarEmailUser
  Scenario: Verificar la actualizacion de unicamente el email de un usuario en Pet Store - OK

    Given path 'user', 'statusUser'
    * set jsonCrearUsuario.email = 'nuevocorreo@gmail.com'
    And request jsonCrearUsuario
    When method put
    Then status 200
    And print response

  @TEST-12 @happypath @ActualizarTelefonoUsuario
  Scenario: Verificar la actualizacion de unicamente el teléfono del usuario en Pet Store - OK

    Given path 'user', 'statusUser'
    * set jsonCrearUsuario.phone = '950402323'
    And request jsonCrearUsuario
    When method put
    Then status 200

  @TEST-13 @happypath @ActualizacionParcialPorParametros
  Scenario Outline: Verificar la actualizacion de unicamente <campo> del usuario - OK
    Given path 'user', 'statusUser'
    * set jsonCrearUsuario.<campo> = '<valor>'
    And request jsonCrearUsuario
    When method put
    Then status 200
    * print 'Se actualizó el campo ' + '<campo>' + ' con éxito'

    Examples:

      | campo | valor                  |
      | email | unnuevocorreo@gmail.com  |
      | phone | 950456456              |

  @TEST-14 @happypath @LoginDespuesDeCrearUsuario
  Scenario: Verificar login inmediatamente después de crear usuario en Pet Store - OK

    Given path 'user/login'
    And param username = 'statusUser'
    And param password = '123'
    When method get
    Then status 200
    And match response.message contains 'logged in user session'

  @TEST-15 @happypath @MostrarUsuarioCreadoEnArray
  Scenario: Verificar que un usuario creado con array exista en Pet Store - OK

    Given path 'user', 'Usuario201'
    When method get
    Then status 200
    And match response.username == 'Usuario201'

  @TEST-16 @unhappypath @UsuarioInexistente
  Scenario: Consultar un usuario con username inexistente en Pet Store - ERROR

    Given path 'user', 'userNoExiste'
    When method get
    Then status 404

  @TEST-17 @unhappypath @MensajeUserInexistente
  Scenario: Mostrar el mensaje user not found para un usuario inexistente en Pet Store - ERROR

    Given path 'user', 'userNoExiste'
    When method get
    Then status 404
    And print response.message

  @TEST-18 @unhappypath @BUG-LOGIN-001
  Scenario: Login con password incorrecto debería devolver 401 - ERROR - Defecto API

    Given path 'user/login'
    And param username = 'UsuarioArray1'
    And param password = 'incorrecto'
    When method get
    # Actualmente la API devuelve 200, no valida si la contraseña igual inicia sesion
    Then status 401


  @TEST-19 @unhappypath @BUG-LOGIN-002
  Scenario Outline: <caso> debería devolver <expectedStatus>- ERROR - Defecto API
    Given path 'user/login'

    * if ('<user>' != 'null') karate.set('params', { username: '<user>', password: '<pass>' })
    And params karate.get('params', {})
    When method get
    # Actualmente la API devuelve 200 en todos los casos
    Then status <expectedStatus>

    Examples:
      | caso                          | user           | pass        | expectedStatus |
      | Password incorrecto           | UsuarioArray1  | incorrecto  | 401            |
      | Sin parámetros enviados       | null           | null        | 400            |

  @TEST-20 @unhappypath @BUG-LOGIN-003
  Scenario: Login sin enviar username ni password debería devolver 400 - ERROR - Defecto API

    Given path 'user/login'
    When method get
    # Actualmente la API devuelve 200, inicia sesion sin haber pasado el usuario y contraseña
    Then status 400

  @TEST-21 @unhappypath @EliminarUsuarioInexistente
  Scenario: Eliminar un usuario inexistente en Pet Store - ERROR

    Given path 'user', 'noExisteUser'
    When method delete
    Then status 404

  @TEST-22 @unhappypath @MensajeEliminarUsuarioInexistente
  Scenario: Mostrar mensaje user not found al eliminar un usuario inexistente en Pet Store - ERROR

    Given path 'user', 'noExisteUser'
    When method delete
    Then status 404
    And print 'User not found'

  @TEST-23 @unhappypath @UsuarioInexistente
  Scenario Outline: <caso> en Pet Store - ERROR
    Given path 'user', 'userNoExiste'
    When method <metodo>
    Then status 404
    And print '<message>'

    Examples:

      | caso                               | metodo | message |
      | Consultar username inexistente     | get    | User not found|
      | Eliminar usuario inexistente       | delete | User not found|

  @TEST-24 @unhappypath @BUG-USER-001
  Scenario:  Crear usuario con body vacío debería devolver 400 - ERROR - Defecto API

    Given path 'user'
    And request {}
    When method post
    # Actualmente la API devuelve 200 y crea el usuario por defecto
    Then status 400

  @TEST-25 @unhappypath @BUG-USER-002
  Scenario: Crear usuario duplicado debería devolver 409 - ERROR - Defecto API

    Given path 'user'
    And request jsonCrearUsuario
    When method post
    # Actualmente la API devuelve 200 y permite duplicados
    Then status 409

  @TEST-26 @unhappypath @BUG-USER-003
  Scenario: Actualizar usuario inexistente debería devolver 404 - ERROR - Defecto API

    Given path 'user', 'noExiste123iuoiuoiu'
    And request jsonCrearUsuario
    When method put
     # Actualmente la API devuelve 200 aunque el usuario no exista
    Then status 404

  @TEST-27 @unhappypath @MetodoIncorrecto
  Scenario: Enviar método POST a endpoint login - ERROR

    Given path 'user/login'
    When method post
    Then status 405

  @TEST-28 @unhappypath @BUG-USER-004
  Scenario Outline: Validar comportamiento con caracteres especiales en <campo> - ERROR - Defecto API
    Given path 'user'
    * set jsonCrearUsuario.<campo> = '<valor>'
    And request jsonCrearUsuario
    When method post
    #Actualmente la API devuelve 200 y acepta valores inválidos
    Then status 400
    * print 'La API aceptó el valor: ' + '<valor>'

    Examples:

      | campo     | valor                 |
      | username  | user name con espacio |
      | firstName | <script>alert(1)</script> |
      | email     | email_invalido.com    |


  @TEST-29 @unhappypath @BUG-USER-005
  Scenario Outline: Crear usuario con longitud inválida en <campo> <tipo> - ERROR - Defecto API
    Given path 'user'
    * set jsonCrearUsuario.<campo> = '<valor>'
    And request jsonCrearUsuario
    When method post
    # Actualmente la API devuelve 200 y no valida longitud
    Then status 400

    Examples:

      | campo    | tipo    | valor                                      |
      | username | Corto   | a                                          |
      | username | Largo   | usuario_con_un_nombre_extremadamente_largo |
      | password | Mínimo  | 1                                          |

  @TEST-30 @unhappypath @BUG-USER-006
  Scenario Outline: Enviar tipo de dato incorrecto en el campo <campo> - ERROR - Defecto API
    Given path 'user'
    * set jsonCrearUsuario.<campo> = <valor>
    And request jsonCrearUsuario
    When method post
    # Actualmente la API no valida tipos correctamente
    Then status 400

    Examples:

      | campo    | valor    |
      | id       | "abc"    |
      | phone    | true     |
      | userStatus | "alto" |