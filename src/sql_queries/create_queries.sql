create database tmdb_movie_analytics;

use tmdb_movie_analytics;

create table movies(
    movie_id int primary key,
    title varchar(255),
    original_language varchar(10),
    release_date date,
    runtime int,
    budget bigint,
    revenue bigint,
    popularity float,
    vote_average float,
    vote_count int,
    status varchar(50),
    overview text
);

create table genres(
    genre_id int primary key,
    genre_name varchar(50)
);

create table movie_genres(
    movie_id int,
    genre_id int,
    foreign key (movie_id) references movies(movie_id),
    foreign key (genre_id) references genres(genre_id)
);

create table `cast`(
    cast_row_id int primary key auto_increment,
    movie_id int,
    person_id int,
    actor_name varchar(255),
    character_name varchar(255),
    cast_order int,
    foreign key (movie_id) references movies(movie_id)
);

create table crew(
    crew_row_id int primary key auto_increment,
    movie_id int,
    person_id int,
    person_name varchar(255),
    job varchar(100),
    department varchar(100),
    foreign key (movie_id) references movies(movie_id)
);

create table movie_keywords(
    movie_id int,
    keyword_id int,
    keyword_name varchar(100),
    foreign key (movie_id) references movies(movie_id)
);