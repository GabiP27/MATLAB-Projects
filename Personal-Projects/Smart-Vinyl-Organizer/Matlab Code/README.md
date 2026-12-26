# Vinyl Organizer – Machine Learning 🎵

A MATLAB project that analyzes vinyl record covers using image processing and color analysis techniques to organize albums according to their visual similarity.

The project extracts dominant colors from album covers, calculates chromatic distances between records and applies an optimization algorithm to find a visually coherent arrangement.

## Features

- **Image Processing:** Loads album covers in JPG, JPEG and PNG formats.
- **Color Extraction:** Uses K-means clustering to identify the five dominant colors and their relative proportions.
- **Color Analysis:** Converts image data into CIELAB color space and calculates color statistics.
- **Data Preparation:** Standardizes extracted features and organizes album and artist information into tables.
- **Color Similarity:** Builds a weighted distance matrix based on the similarity between dominant color palettes.
- **Optimization:** Uses the Nearest Neighbor algorithm combined with 2-opt to minimize the total chromatic distance between consecutive albums.
- **Visualization:** Displays album covers, dominant color palettes, the distance matrix and the final optimized arrangement.

## Technologies

- MATLAB
- Image Processing
- K-means Clustering
- CIELAB Color Space
- Nearest Neighbor
- 2-opt Optimization

## Objective

The objective is to arrange vinyl records according to the color similarity of their album covers, combining image processing, color analysis and combinatorial optimization.

This project was developed as an initial exploration of image-based data analysis and optimization, later evolving into **Smart Vinyl Organizer**, an interactive MATLAB App Designer application with additional color spaces and optimization algorithms.
