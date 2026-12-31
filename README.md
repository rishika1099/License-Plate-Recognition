# License Plate Recognition: Image Enhancement

A MATLAB script that isolates the characters on a license plate from a photo, using classical image processing. Written for an undergraduate Image Processing course (CSE4019, VIT).

The script covers the enhancement and segmentation stages. Character recognition (reading the plate as text) is not implemented.

## How it works

1. Resize the image to 300 x 500 and convert it to grayscale.
2. Binarize it with Otsu's threshold (`graythresh`) and invert it, so dark characters become white.
3. Remove specks smaller than 30 pixels.
4. Find the large regions (over 3000 or 3500 pixels, depending on input size), such as the plate border and car body.
5. Subtract those regions, then remove anything smaller than 200 pixels, leaving the characters.

## Running it

Requires MATLAB with the Image Processing Toolbox.

1. Put a plate photo in this folder and name it `3.jpg`, or change the filename in the `imread` line. No sample image is included.
2. Run `plate_enhancement`.

Four figures show the binary image, the large regions, the difference, and the final characters.

## Limitations

- The area thresholds are fixed and were chosen by hand, so other photos may need different values.
- It assumes dark characters on a light plate.
- There is no plate detection step, so the plate should fill a good part of the frame.

## References

- "License Plate Recognition (LPR): A Review with Experiments for Malaysia Case Study", Nuzulha Khilwani Ibrahim et al.
- "Automatic License Plate Recognition using Extracted Features", N. Saleem, H. Muazzam, H. M. Tahir and U. Farooq.
