FROM golang:latest

RUN go version
ENV GOPATH=/

COPY . ./

##RUN apt-get update
#RUN apt-get -y install postgresql-client
#
#RUN chmod +x postgres-whait.sh


RUN go mod download
RUN go build -o Mini_avito_backend_service ./cmd/main.go

CMD ["./Mini_avito_backend_service"]