FROM swipl:latest

WORKDIR /app

COPY motor.pl servidor.pl index.html ./

EXPOSE 8080

CMD ["swipl", "-q", "-s", "servidor.pl"]
