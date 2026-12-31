# License Plate Recognition: Image Enhancement

A MATLAB script that isolates the characters on a license plate from a photo, using classical image processing. Written for an undergraduate Image Processing course (CSE4019, VIT).

The script covers the enhancement and segmentation stages. Character recognition (reading the plate as text) is not implemented.

## How it works

![Pipeline diagram: the photo is resized, converted to grayscale and binarized, then the large regions are subtracted so only the characters LK 421 TF remain](images/pipeline.png)

1. Resize the image to 300 x 500 and convert it to grayscale.
2. Binarize it with Otsu's threshold (`graythresh`) and invert it, so dark characters become white.
3. Remove specks smaller than 30 pixels.
4. Find the large regions (over 3000 or 3500 pixels, depending on input size), such as the plate border and car body.
5. Subtract those regions, then remove anything smaller than 200 pixels, leaving the characters plus any leftover mid-sized regions (such as the trim in the car photo).

## Example results

| Stage | Plate only | Plate on a car |
|---|---|---|
| Input | <img src="images/plate_input.png" width="300" alt="Venezuelan plate reading LK 421 TF"> | <img src="images/car_input.png" width="300" alt="Rear of a silver car with a Tennessee plate"> |
| Binary image (step 3) | <img src="images/plate_binary.png" width="300" alt="Binary image with the plate characters in white"> | <img src="images/car_binary.png" width="300" alt="Binary image with the plate characters and car body in white"> |
| Large regions (step 4) | <img src="images/plate_large_regions.png" width="300" alt="Only the plate border remains"> | <img src="images/car_large_regions.png" width="300" alt="Only the car body remains"> |
| Final output (step 5) | <img src="images/plate_final.png" width="300" alt="Only the characters LK 421 TF remain"> | <img src="images/car_final.png" width="300" alt="The characters 69PWNDU and some leftover car trim remain"> |

The first three rows come from the original course report. The final output row was generated later by running the script on the same two inputs in GNU Octave.

## Running it

Requires MATLAB with the Image Processing Toolbox.

1. Run `plate_enhancement` from the repository folder. It uses `images/plate_input.png` by default.
2. To try another image, change the filename in the `imread` line to `"images/car_input.png"` or your own photo.

Four figures show the binary image, the large regions, the difference, and the final characters.

## Limitations

- The area thresholds are fixed and were chosen by hand, so other photos may need different values.
- It assumes dark characters on a light plate.
- There is no plate detection step, so the plate should fill a good part of the frame.

## References

- "License Plate Recognition (LPR): A Review with Experiments for Malaysia Case Study", Nuzulha Khilwani Ibrahim et al.
- "Automatic License Plate Recognition using Extracted Features", N. Saleem, H. Muazzam, H. M. Tahir and U. Farooq.
