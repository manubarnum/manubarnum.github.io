FROM ruby:3.4-slim

# outils de compilation pour les extensions natives des gems
RUN apt-get update \
  && apt-get install -y --no-install-recommends build-essential git \
  && rm -rf /var/lib/apt/lists/*

WORKDIR /srv/jekyll

# installer les dépendances
COPY Gemfile Gemfile.lock* ./
RUN bundle install

# copier le reste du site
COPY . .

# générer les pages de tags et de catégories
RUN ruby bin/generate_tags.rb && ruby bin/generate_categories.rb

EXPOSE 4000
CMD ["bundle", "exec", "jekyll", "serve", "--host", "0.0.0.0", "--livereload", "--force_polling"]
