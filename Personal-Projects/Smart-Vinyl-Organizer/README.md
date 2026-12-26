# Smart Vinyl Organizer 🎵

**Smart Vinyl Organizer** is a MATLAB application designed to automatically organize vinyl records based on the color similarity of their album covers.

The application uses image processing and color analysis techniques to extract the dominant colors from each cover and calculate the chromatic distance between records. It then applies different optimization algorithms to find an arrangement that minimizes the total color difference between consecutive albums.

## Key Features

- **Image Processing:** Loads and analyzes album cover images in JPG, JPEG and PNG formats.
- **Color Extraction:** Uses K-means clustering to identify the five dominant colors in each album cover.
- **Color Spaces:** Supports RGB, CIELAB and HSV color models for color similarity analysis.
- **Similarity Measurement:** Calculates a weighted chromatic distance between vinyl records based on their dominant colors and relative proportions.
- **Optimization Algorithms:** Implements four approaches to find an optimal arrangement:
  - Nearest Neighbor + 2-opt
  - Simulated Annealing
  - Genetic Algorithm
  - Ant Colony Optimization
- **Visual Results:** Displays the ordered distance matrix and a simulated vinyl shelf showing the final arrangement.
- **Customizable Analysis:** Allows users to select the visible portion and side of each album cover used for color extraction.

## Technologies

- MATLAB
- MATLAB App Designer
- Image Processing
- K-means Clustering
- Combinatorial Optimization
- Metaheuristic Algorithms

## Objective

The main goal is to create a visually harmonious vinyl collection by arranging album covers so that consecutive records have similar color palettes.

This project combines image processing, color science and optimization techniques in an interactive MATLAB application.
## Results

### Distance matrix
![Distance matrix](images/Matriz_distancias.png)

### Optimised vinyl order
![Optimised vinyl order](images/Vinilos_optim_estanteria.jpg)
