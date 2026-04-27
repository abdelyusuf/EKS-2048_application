FROM python:3.11-alpine AS builder

WORKDIR /app


RUN addgroup -S appgroup && adduser -S appuser -G appgroup

COPY . .

RUN chown -R appuser:appgroup /app


FROM gcr.io/distroless/python3

WORKDIR /app

COPY --from=builder /app /app

COPY --from=builder /etc/passwd /etc/passwd
COPY --from=builder /etc/group /etc/group

USER appuser

EXPOSE 3000

CMD ["-m", "http.server", "3000"]