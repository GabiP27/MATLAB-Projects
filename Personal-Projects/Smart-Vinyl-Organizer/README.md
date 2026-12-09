### Smart Vinyl Organizer | MATLAB & Machine Learning

Developed a MATLAB-based application to automatically organize vinyl records according to the colour composition of their album covers.

- **Image Processing:** Imported and processed album-cover images, converting RGB data into the CIELAB colour space.
- **Machine Learning:** Applied unsupervised K-means clustering to identify the five dominant colours in each album cover and quantify their relative proportions.
- **Data Analysis:** Developed a pairwise colour-distance matrix to measure chromatic similarities between vinyl records.
- **Optimization:** Implemented a Nearest Neighbour algorithm combined with 2-opt local search to minimize colour differences between consecutive album covers.
- **Visualization:** Generated colour palettes and visual representations of the optimized vinyl arrangement.

**Technologies:** MATLAB, Image Processing, K-means Clustering, CIELAB, Combinatorial Optimization.

## Results

### Distance matrix
![Distance matrix](images/Matriz_distancias.png)

### Optimised vinyl order
![Optimised vinyl order](images/Orden_optimizado_de_vinilos.png)
