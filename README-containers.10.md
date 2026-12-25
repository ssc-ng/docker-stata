## NOTES for Stata 10

- **A license for a more recent version of Stata does NOT work with Stata 10.** You need a license issued for Stata 10. We tested licenses for Stata 12, 13, 14, 16, 17, 18, and 19: all were rejected, with one of these messages:

  ```
  License is invalid
  ```
  ```
  License not applicable to this Stata
  ```

  This differs from the Stata 11 image, which does accept many more recent licenses.

- Mount the license at `/usr/local/stata10/stata.lic`:

  ```
  docker run -it --rm \
    -v $(pwd)/stata.lic.10:/usr/local/stata10/stata.lic \
    -v $(pwd):/code \
    sscng/stata10:latest
  ```

- This is a single (monolithic) image containing all editions. The default is `stata-mp`. If your license is for another edition, add `--entrypoint stata-se` or `--entrypoint stata`.

- Dated tags correspond to the date of the Stata files, not the date the image was built:

  | Tag | Stata version |
  |-----|---------------|
  | `latest`, `10.1`, `2010-06-10` | 10.1 (final update, 10 Jun 2010) |
  | `2007-06-26` | 10.0 (original release, 26 Jun 2007) |

- The image is based on Ubuntu 22.04. Later Ubuntu LTS releases no longer provide `libncurses5`, which Stata 10 requires.
