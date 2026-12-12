# Zadanie 3: Podstawowe formatowanie promptu

Asystent: Claude

## Prompt 1: `dockerfile node`

```dockerfile
FROM node
WORKDIR /app
COPY . .
RUN npm install
CMD ["node", "index.js"]
```

## Prompt 2: ustrukturyzowany (Node 18, package*.json, port 3000, npm start)

```dockerfile
FROM node:18
WORKDIR /app
COPY package.json package-lock.json ./
RUN npm ci
COPY . .
EXPOSE 3000
CMD ["npm", "start"]
```

## Wnioski

- Przy krótkim prompcie model zgaduje: wersję obrazu, plik startowy, port.
- Przy prompcie z listą wymagań wynik je spełnia i korzysta z cache warstw (najpierw package*.json).
- Uwaga: Node 18 nie jest już wspierany (EOL w 2025 r.). W prawdziwym projekcie lepiej wziąć nowszą wersję LTS.
