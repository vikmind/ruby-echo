FROM ruby:3.2
WORKDIR /app
COPY server.rb .
RUN gem install webrick
EXPOSE 8080
CMD ["ruby", "server.rb"]
