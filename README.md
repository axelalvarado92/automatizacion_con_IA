🧠 Arquitectura Serverless con IA

Este proyecto implementa una arquitectura event-driven en AWS que automatiza el procesamiento de contenido utilizando inteligencia artificial.

🚀 ¿Cómo funciona?

Un usuario crea un artículo a través de una API.

La API guarda el contenido en una tabla de DynamoDB.

DynamoDB Streams detecta el nuevo registro y dispara un evento.

EventBridge Pipes envía ese evento a Step Functions.

Step Functions orquesta el flujo:

Genera un resumen del artículo usando IA.

Crea automáticamente posts para LinkedIn y X.

Ejecuta tareas en paralelo para mejorar eficiencia.

Finalmente, se obtiene contenido listo para ser utilizado o distribuido.

⚙️ Tecnologías utilizadas

AWS API Gateway

AWS Lambda

Amazon DynamoDB + Streams

Amazon EventBridge Pipes

AWS Step Functions

OpenAI API (generación de contenido con IA)

🎯 Resultado

Cada vez que se crea un artículo, el sistema automáticamente:

Genera un resumen con inteligencia artificial

Crea publicaciones para redes sociales

Procesa todo de forma escalable y sin intervención manual

💡 Caso de uso

Este tipo de arquitectura puede ser utilizada por equipos de marketing o contenido para automatizar la generación y distribución de publicaciones, reduciendo tiempos y mejorando la consistencia.
