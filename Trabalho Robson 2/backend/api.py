from flask import Flask, request, jsonify
from pyswip import Prolog
from flask_cors import CORS

app = Flask(__name__)
CORS(app)

prolog = Prolog()
prolog.consult("consulta.pl")

@app.get("/recomendar")
def recomendar():
    aluno = request.args.get("aluno")

    if not aluno:
        return jsonify({"erro": "Forneça o nome do aluno"}), 400

    query = list(prolog.query(f"listar_recomendados({aluno}, Lista)"))

    if len(query) == 0:
        return jsonify({"erro": "Aluno não encontrado"}), 404

    cursos = query[0]["Lista"]

    return jsonify({"aluno": aluno, "recomendados": cursos})

if __name__ == "__main__":
    app.run(host="0.0.0.0", port=5000)

