from fastapi import FastAPI, Request, Form, HTTPException
from fastapi.responses import HTMLResponse, RedirectResponse
from fastapi.templating import Jinja2Templates
from database import Database
import hashlib

app = FastAPI()
templates = Jinja2Templates(directory="templates")
db = Database()

# Simulação simples de sessão
sessions = {}

@app.get("/", response_class=HTMLResponse)
async def login_page(request: Request):
    return templates.TemplateResponse("login.html", {"request": request})

@app.post("/login")
async def login(request: Request, username: str = Form(...), password: str = Form(...)):
    user = db.verificar_usuario(username, password)
    if user:
        session_id = hashlib.md5(f"{username}{password}".encode()).hexdigest()
        sessions[session_id] = user
        response = RedirectResponse(url="/alunos", status_code=303)
        response.set_cookie(key="session_id", value=session_id)
        return response
    else:
        return templates.TemplateResponse("login.html", {
            "request": request, 
            "error": "Credenciais inválidas"
        })

@app.get("/logout")
async def logout():
    response = RedirectResponse(url="/", status_code=303)
    response.delete_cookie(key="session_id")
    return response

def verificar_sessao(request: Request):
    session_id = request.cookies.get("session_id")
    if not session_id or session_id not in sessions:
        raise HTTPException(status_code=401, detail="Não autenticado")
    return True

@app.get("/alunos", response_class=HTMLResponse)
async def listar_alunos(request: Request):
    if not verificar_sessao(request):
        return RedirectResponse(url="/")
    
    alunos = db.get_alunos()
    return templates.TemplateResponse("alunos.html", {
        "request": request, 
        "alunos": alunos
    })

@app.get("/professores", response_class=HTMLResponse)
async def listar_professores(request: Request):
    if not verificar_sessao(request):
        return RedirectResponse(url="/")
    
    professores = db.get_professores()
    return templates.TemplateResponse("professores.html", {
        "request": request, 
        "professores": professores
    })

@app.get("/disciplinas", response_class=HTMLResponse)
async def relatorio_disciplinas(request: Request):
    if not verificar_sessao(request):
        return RedirectResponse(url="/")
    
    dados = db.get_disciplinas_com_alunos()
    
    disciplinas = {}
    for item in dados:
        if item['disciplina_nome'] not in disciplinas:
            disciplinas[item['disciplina_nome']] = {
                'horario': item['horario'],
                'professor': item['professor_nome'],
                'alunos': []
            }
        
        if item['aluno_nome']:
            disciplinas[item['disciplina_nome']]['alunos'].append({
                'nome': item['aluno_nome'],
                'notas': [item['nota1'], item['nota2'], item['nota3'], item['nota4']]
            })
    
    return templates.TemplateResponse("disciplinas.html", {
        "request": request, 
        "disciplinas": disciplinas
    })

@app.get("/atestado", response_class=HTMLResponse)
async def atestado_matricula(request: Request):
    if not verificar_sessao(request):
        return RedirectResponse(url="/")
    
    dados = db.get_atestado_matricula()
    
    alunos = {}
    for item in dados:
        if item['aluno_nome'] not in alunos:
            alunos[item['aluno_nome']] = []
        
        alunos[item['aluno_nome']].append({
            'disciplina': item['disciplina_nome'],
            'professor': item['professor_nome'],
            'horario': item['horario'],
            'notas': [item['nota1'], item['nota2'], item['nota3'], item['nota4']]
        })
    
    return templates.TemplateResponse("atestado.html", {
        "request": request, 
        "alunos": alunos
    })

if __name__ == "__main__":
    import uvicorn
    uvicorn.run(app, host="0.0.0.0", port=8000)