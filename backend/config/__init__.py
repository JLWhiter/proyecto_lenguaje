"""Registro del driver MySQL.

El proyecto usa PyMySQL (puro Python) como adaptador de MySQL. Django espera
`MySQLdb`, así que se registra aquí: este paquete se importa antes de cargar
`config.settings`, por lo que el registro queda activo para todo el proceso
(`manage.py`, WSGI, ASGI, tests).
"""

import pymysql

pymysql.install_as_MySQLdb()
