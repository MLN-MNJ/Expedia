#!/bin/bash

echo "Starting backend..."
cd adaptive_review_engine
pip install -r requirements.txt
uvicorn api_server:app --host 0.0.0.0 --port 10000 &

echo "Starting frontend..."
cd ../gapquest-react-stl-2
npm install
npm run build

npx serve -s dist -l 3000
