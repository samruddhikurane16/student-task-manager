import mysql.connector

# def get_database_connection():
#     connection = mysql.connector.connect(
#         host = 'gateway01.ap-southeast-1.prod.aws.tidbcloud.com',
#         user = '4KtAgXCxcZ8EbdB.root',
#         password = 'JVee2D6l6b9iumBm',
#         database = 'students_task_manager',
#         port = 4000
#     )

#     return connection

def get_database_connection():
    connection = mysql.connector.connect(
        host = 'localhost',
        user = 'root',
        password = 'Samu_21',
        database = 'students_task_manager'
    )

    return connection