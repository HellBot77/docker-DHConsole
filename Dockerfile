FROM alpine/git AS base

ARG TAG=latest
RUN git clone https://github.com/Anyrainel/DHConsole.git && \
    cd DHConsole && \
    ([[ "$TAG" = "latest" ]] || git checkout ${TAG}) && \
    rm -rf .git && \
    sed -i 's|/DHConsole/||g' vite.config.ts src/main.tsx src/App.tsx

FROM --platform=$BUILDPLATFORM node:alpine AS build

WORKDIR /DHConsole
COPY --from=base /git/DHConsole .
RUN npm ci && \
    npm run build

FROM joseluisq/static-web-server

COPY --from=build /DHConsole/dist ./public
