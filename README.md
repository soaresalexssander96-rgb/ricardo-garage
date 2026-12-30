# Ricardo Garage

Site no ar: https://ricardogarage.vercel.app (área do dono em `/#dono`).

- `index.html`: o site e a área do dono
- `api/foto.js`: entrega as fotos dos veículos
- `api/carro.js`: link de cada veículo (`/carro/código`), com foto e nome no WhatsApp
- `firestore.rules`: regras de segurança (copiar em Firebase > Firestore > Regras)

## Liberar um dono

1. Firebase > Authentication > Adicionar usuário (e-mail e senha).
2. Copie o UID dele.
3. Firestore > coleção `donos` > Adicionar documento, com o UID como ID do documento.

Só quem está em `donos` consegue publicar.
