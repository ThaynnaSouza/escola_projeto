import mysql.connector
from mysql.connector import Error
import hashlib

class Database:
    def __init__(self):
        self.host = 'localhost'
        self.database = 'escola'
        self.user = 'root'
        self.password = ' '

    def get_connection(self):
        try:
            connection = mysql.connector.connect(
                host=self.host,
                database=self.database,
                user=self.user,
                password=self.password
            )
            return connection
        except Error as e:
            print(f"Erro ao conectar ao MySQL: {e}")
            return None

    def verificar_usuario(self, username: str, password: str):
        connection = self.get_connection()
        if connection:
            try:
                cursor = connection.cursor(dictionary=True)
                password_hash = hashlib.md5(password.encode()).hexdigest()
                
                query = "SELECT * FROM usuarios WHERE username = %s AND password_hash = %s"
                cursor.execute(query, (username, password_hash))
                user = cursor.fetchone()
                
                cursor.close()
                connection.close()
                return user
            except Error as e:
                print(f"Erro: {e}")
                return None
        return None

    def get_alunos(self):
        connection = self.get_connection()
        if connection:
            try:
                cursor = connection.cursor(dictionary=True)
                cursor.execute("SELECT * FROM alunos")
                alunos = cursor.fetchall()
                cursor.close()
                connection.close()
                return alunos
            except Error as e:
                print(f"Erro: {e}")
                return []
        return []

    def get_professores(self):
        connection = self.get_connection()
        if connection:
            try:
                cursor = connection.cursor(dictionary=True)
                cursor.execute("SELECT * FROM professores")
                professores = cursor.fetchall()
                cursor.close()
                connection.close()
                return professores
            except Error as e:
                print(f"Erro: {e}")
                return []
        return []

    def get_disciplinas_com_alunos(self):
        connection = self.get_connection()
        if connection:
            try:
                cursor = connection.cursor(dictionary=True)
                query = """
                SELECT d.id, d.nome as disciplina_nome, d.horario, 
                       p.nome as professor_nome,
                       a.nome as aluno_nome,
                       m.nota1, m.nota2, m.nota3, m.nota4
                FROM disciplinas d
                JOIN professores p ON d.professor_id = p.id
                LEFT JOIN matriculas m ON d.id = m.disciplina_id
                LEFT JOIN alunos a ON m.aluno_id = a.id
                ORDER BY d.nome, a.nome
                """
                cursor.execute(query)
                resultados = cursor.fetchall()
                cursor.close()
                connection.close()
                return resultados
            except Error as e:
                print(f"Erro: {e}")
                return []
        return []

    def get_atestado_matricula(self):
        connection = self.get_connection()
        if connection:
            try:
                cursor = connection.cursor(dictionary=True)
                query = """
                SELECT a.nome as aluno_nome, d.nome as disciplina_nome,
                       m.nota1, m.nota2, m.nota3, m.nota4,
                       p.nome as professor_nome, d.horario
                FROM alunos a
                JOIN matriculas m ON a.id = m.aluno_id
                JOIN disciplinas d ON m.disciplina_id = d.id
                JOIN professores p ON d.professor_id = p.id
                ORDER BY a.nome, d.nome
                """
                cursor.execute(query)
                resultados = cursor.fetchall()
                cursor.close()
                connection.close()
                return resultados
            except Error as e:
                print(f"Erro: {e}")
                return []
        return []