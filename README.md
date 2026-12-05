# How Much of a Photo Can You Throw Away?
![Original photo and three compressed versions](figures/hero.png)

SVD compression is very good with images that have patterns that line up exactly vertical or horizontal; for example, an image with just
repeating horizontal stripes was compressed to 0.78% of its original size, but when the stripes were angled even by 5⁰, then the image was
compressed to only 50% of its original size.

## The question
In this project, we asked how SVD worked for image compression, and what were the caveats involved with using it. Image compression, and
data compression in general, is often required in the real world, so learning how SVD handles it would give a valuable introduction to
methods of compression.

## The idea
A grayscale image is a matrix of brightness values. The singular value decomposition (SVD) writes any matrix as a sum of simple rank-one
pieces, ordered from most to least important: $$A = \sigma_1 u_1 v_1^T + \sigma_2 u_2 v_2^T + \cdots$$ Keeping only the first k pieces needs
k(m + n + 1) numbers instead of mn. The Eckart-Young theorem says no other choice of k pieces gives a smaller error.

## Results
1. **[Storage vs. quality.]** The same compression ratio can give different errors for different images; for example, with a compression
   ratio of 100, "camera" has a ~25% relative error and "text" has a ~15% relative error.
![Error vs. compression](figures/error_vs_ratio.png)

2. **[Which images the SVD likes.]** SVD likes horizontal and vertical repetition. If there is none, it has a really hard time compressing it
![Same stripes, different angles](figures/angles.png)

## Limitations
- The error reported by the algorithm does not necessarily correlate to recognizeability; the text image had a small error, but was a grey blob.
- SVD struggles really poorly with images without horizontal or vertical repetition
## How to run it
Open any notebook in `notebooks/`, click "Open in Colab", then
Runtime -> Run all. Our functions are in `src/compress.py`.
## Data and references
- Test images: scikit-image (`skimage.data`), BSD license.
- `data/my_photo.png`: taken by us.
- C. Eckart and G. Young (1936), The approximation of one matrix by another of lower rank, Psychometrika 1, 211-218.

## AI Use
AI was only used to investigate theorems like the Eckhart Young.
## About
Willem Nordhus, Mason Taylor, MATH 344L, University of South Carolina, Fall 2026.
