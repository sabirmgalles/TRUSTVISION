.PHONY: install build run dev test test-api test-ui data
install:    ## Python + Node dependencies
	pip install -r backend/requirements.txt && cd frontend && npm install
build:      ## production UI bundle (served by the API on :8000)
	cd frontend && npm run build
run:        ## http://localhost:8000
	python run.py
dev:        ## API on :8000 + Vite hot-reload on :5173 (two terminals: make run / make dev)
	cd frontend && npm run dev
data:       ## regenerate dataset + database + model from scratch
	rm -f datasets/trustvision.db && python -m datasets.generator && python -c "import sqlite3,pandas as pd;from models import trainer;trainer.train(pd.read_sql('select * from events',sqlite3.connect('datasets/trustvision.db')))"
test: test-api test-ui
test-api:
	python -m pytest -q
test-ui:
	cd frontend && npm test
