Proyecto de Pruebas Automatizadas con Karate

Este proyecto contiene un conjunto de pruebas automatizadas para la API [PetStore](https://petstore.swagger.io/#/), desarrolladas utilizando el framework Karate. Las pruebas cubren varios endpoints, incluyendo la creación, obtención, actualización y eliminación correspondientes a los modulos de usuarios y pedidos.

## 1. Prerrequisitos

Antes de ejecutar las pruebas, asegúrate de tener instalado y configurado lo siguiente en tu sistema:

*   **Java 17:** El proyecto está configurado para usar Java 17.
*   **Apache Maven:** Se utiliza para la gestión de dependencias y la ejecución de las pruebas.
*   **Variables de Entorno:**
    *   `JAVA_HOME`: Debe apuntar al directorio de instalación de tu JDK 17.
    *   `M2_HOME`: Debe apuntar al directorio de instalación de Maven.
    *   Asegúrate de que las carpetas `bin` de Java y Maven estén incluidas en la variable `Path` de tu sistema operativo.
    

## 2. Features desarrollados
*   **Store:** Automatizar pruebas para el módulo de Pedidos en Pet Store.
    * `POST` /store/order: Realizar un pedido.
    * `GET` /store/inventory: Mostrar el inventario de mascotas por estado.
    * `GET` /store/order/{orderId}: Buscar un pedido por su id.
    * `DELETE` /store/order/{orderId}: Eliminar un pedido por su id.

*   **User:** Automatizar pruebas para el módulo de Usuarios en Pet Store.
    * `POST` /user: Crear un usuario en Pet Store.
    * `POST` /user/createWithList: Crear usuarios desde una lista de usuarios en Pet Store.
    * `POST` /user/createWithArray: Crear usuarios desde un array de usuarios en Pet Store.
    * `GET` /user/{username}: Mostar un usuario por username.
    * `PUT` /user/{username}: Actualizar un usuario por username.
    * `DELETE` /user/{username}: Eliminar un usuario por username.
    * `GET` /user/login: Login de un usuario al sistema.
    * `GET` /user/logout: Logout de un usuario del sistema.
    
## 3. Ejecución de las Pruebas

Todas las pruebas se ejecutan desde la línea de comandos, ubicándote en la raíz del proyecto. El proyecto permite ejecutar las pruebas según el Feature (Store o User), ID de prueba específico o por tipo de flujo (Happy Path o Unhappy Path).

## Feature Store

Para ejecutar el conjunto completo de pruebas del feature Store, utiliza el siguiente comando. Ejecutar regresión completa en el entorno (`cert`).

```bash
mvn clean test -Dtest=StoresRunner -Dkarate.options="--tags @regresion" -Dkarate.env=cert
```
### Ejecutar por test específico

Para ejecutar un test específico del feature Store, utiliza el siguiente comando, indicando el test que se desea ejecutar en -Dkarate.options="--tags @".

```bash
mvn clean test -Dtest=StoresRunner -Dkarate.options="--tags @TEST-1"
```

### Ejecutar por tipo de flujo

Para ejecutar por tipo de flujo, utiliza los siguientes comandos, dependiendo del tipo de flujo deseado.

```bash
# Happy Paths
mvn clean test -Dtest=StoresRunner -Dkarate.options="--tags @happypath" -Dkarate.env=cert

# Unhappy Paths
mvn clean test -Dtest=StoresRunner -Dkarate.options="--tags @unhappypath" -Dkarate.env=cert
```

## Feature User

Para ejecutar el conjunto completo de pruebas del feature User, utiliza el siguiente comando. Ejecutar regresión completa en el entorno (`cert`).

```bash
mvn clean test -Dtest=UsersRunner -Dkarate.options="--tags @regresion" -Dkarate.env=cert
```
### Ejecutar por test específico

Para ejecutar un test específico del feature User, utiliza el siguiente comando, indicando el test que se desea ejecutar en -Dkarate.options="--tags @".

```bash
mvn clean test -Dtest=UsersRunner -Dkarate.options="--tags @TEST-1"
```

### Ejecutar por tipo de flujo

Para ejecutar por tipo de flujo, utiliza los siguientes comandos, dependiendo del tipo de flujo deseado.

```bash
# Happy Paths
mvn clean test -Dtest=UsersRunner -Dkarate.options="--tags @happypath" -Dkarate.env=cert

# Unhappy Paths
mvn clean test -Dtest=UsersRunner -Dkarate.options="--tags @unhappypath" -Dkarate.env=cert
```
## 4. Defectos Detectados en la API

Durante la ejecución de los escenarios negativos (**Unhappy Path**), se detectaron comportamientos que no cumplen con buenas prácticas REST ni validaciones estándar. Por lo cual el reporte de Karate indica fallos de los test. 

> ⚠ **Importante:**  
> Estos fallos corresponden a comportamientos de la API pública de [Swagger Petstore](https://petstore.swagger.io/), no a errores en las pruebas automatizadas.

---

### Gestión de defectos mediante etiquetas

Los escenarios donde se detectaron defectos fueron etiquetados explícitamente con identificadores de bug, por ejemplo:

```gherkin
@TEST-15 @unhappypath @BUG-STORE-004
Scenario: Crear pedido con quantity negativa debería devolver 400 - ERROR - Defecto API
```
> "Los escenarios fallidos evidencian defectos reales de la API y forman parte del análisis de calidad del sistema."