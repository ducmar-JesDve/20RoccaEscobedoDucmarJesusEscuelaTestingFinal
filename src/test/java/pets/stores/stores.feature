@regresion
Feature: Automatizar el backend Pet Store modulo Store

  Background:
    * url apiPetStore
    * def jsonCrearPedido = read('classpath:archivosJson/storejson/crearPedido.json')

    @TEST-1 @happypath @CrearPedido
    Scenario: Verificar la creacion de un pedido en Pet Store - OK
      Given path 'store/order'
      And request jsonCrearPedido
      When method post
      Then status 200
      And match response ==
        """
        {
          id: '#number',
          petId: '#number',
          quantity: '#number',
          shipDate: '#string',
          status: '#string',
          complete: '#boolean'
        }
        """
      And print response
      * def idPedido = response.id

    @TEST-2 @happypath @CrearPedidoEstadoApproved
    Scenario: Verificar la creacion de un pedido con estado approved en Pet Store - OK

      Given path 'store/order'
      * set jsonCrearPedido.status = 'approved'
      And request jsonCrearPedido
      When method post
      Then status 200
      And match response.status == "approved"

    @TEST-3 @happypath @CrearPedidoEstadoDelivered
    Scenario: Verificar la creacion de un pedido con estado delivered en Pet Store - OK

      Given path 'store/order'
      * set jsonCrearPedido.status = 'delivered'
      And request jsonCrearPedido
      When method post
      Then status 200
      And match response.status == "delivered"

    @TEST-4 @happypath @CrearPedidoPorEstado
    Scenario Outline: Crear pedido con estado <estado> en Pet Store - OK
      Given path 'store/order'
      * set jsonCrearPedido.status = '<estado>'
      And request jsonCrearPedido
      When method post
      Then status 200
      And match response.status == '<estado>'

      Examples:

        | estado    |
        | approved  |
        | delivered |
        | placed    |

    @TEST-5 @happypath @MostrarPedido
    Scenario: Mostrar un pedido por id en Pet Store- OK

      * def idOrder = call read('classpath:pets/stores/stores.feature@CrearPedido')

      Given path 'store/order/', idOrder.idPedido
      When  method get
      Then status 200
      And print response

    @TEST-6 @happypath @MostrarInventarioMascotasPorEstado
    Scenario: Mostrar el inventario de mascotas por estado en Pet Store - OK

      Given path 'store/inventory'
      When method get
      Then status 200
      And match response == '#object'
      And print response

    @TEST-7 @happypath @EliminarPedido
    Scenario: Verificar la eliminacion de un pedido por su id en Pet Store - OK

      Given path 'store/order'
      * set jsonCrearPedido.id = 346
      * set jsonCrearPedido.petId = 1
      * set jsonCrearPedido.quantity = 1
      And request jsonCrearPedido
      When method post
      Then status 200
      * def idPedido = response.id

      Given path 'store/order', idPedido
      When method delete
      Then status 200
      And print response

    @TEST-8 @unhappypath @ConsultarPedidoIdNoNumerico
    Scenario: Consultar pedido con ID no numérico en Pet Store - ERROR

      Given path 'store/order', 'prueba'
      When method get
      Then status 404
      And print response

    @TEST-9 @unhappypath @BuscarPedidoInexistente
    Scenario: Consultar pedido inexistente y mostrar el mensaje Order not found en Pet Store - ERROR

      Given path 'store/order', 99999999
      When method get
      Then status 404
      And print response.message

    @TEST-10 @unhappypath @EliminarPedidoInexistente
    Scenario: Eliminar un pedido inexistente y mostrar el mensaje Order not found en Pet Store - ERROR

      Given path 'store/order', 88888888
      When method delete
      Then status 404
      And print response.message

    @TEST-11 @unhappypath @PedidoNoEncontrado
    Scenario Outline: <caso> - ERROR
      Given path 'store/order', <id>
      When method <metodo>
      Then status 404
      And match response.message == '<mensaje>'

      Examples:

        | caso                         | id       | metodo | mensaje|
        | Consultar pedido inexistente | 99999999 | get    | Order not found|
        | Eliminar pedido inexistente  | 88888888 | delete | Order Not Found|

    @TEST-12 @unhappypath @CrearPedidoIdString
      Scenario: Crear un pedido con id string en Pet Store - ERROR

        Given path 'store/order'
        * set jsonCrearPedido.id = "prueba"
        And request jsonCrearPedido
        When method post
        Then status 500

    @TEST-13  @unhappypath @BUG-STORE-001
    Scenario: Crear pedido sin campos obligatorios debería devolver 400 - ERROR - Defecto API

      Given path 'store/order'
      * remove jsonCrearPedido.petId
      * remove jsonCrearPedido.quantity
      * remove jsonCrearPedido.shipDate
      * remove jsonCrearPedido.status
      * remove jsonCrearPedido.complete
      And request jsonCrearPedido
      When method post
      # Actualmente la API devuelve 200 y crea el pedido aunque faltan campos obligatorios
      Then status 400



    @TEST-14 @unhappypath @BUG-STORE-002
    Scenario: Crear pedido con body vacío debería devolver 400 - ERROR - Defecto API

      Given path 'store/order'
      And request {}
      When method post
      Then status 200
      # Actualmente la API devuelve 200 y genera valores por defecto en lugar de rechazar la solicitud
      Then status 400

    @TEST-15 @unhappypath @BUG-STORE-004
    Scenario: Crear pedido con quantity negativa debería devolver 400 - ERROR - Defecto API

      Given path 'store/order'
      * set jsonCrearPedido.id = 333
      * set jsonCrearPedido.petId = 1
      * set jsonCrearPedido.quantity = -3
      And request jsonCrearPedido
      When method post
       # Actualmente la API devuelve 200 y permite cantidades negativas
      Then status 400

    @TEST-16 @unhappypath @BUG-STORE-005
    Scenario Outline: Crear pedido faltando campo <campo> debería devolver 400 - ERROR - Defecto API
      Given path 'store/order'
      * remove jsonCrearPedido.<campo>
      And request jsonCrearPedido
      When method post
      # Actualmente la API devuelve 200 y no valida la ausencia del campo
      Then status 400

      Examples:

        | campo    |
        | petId    |
        | quantity |
        | status   |



