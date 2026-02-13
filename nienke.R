# We just needed a script for demonstration purposes
x <- y <- seq(-2, 2, length.out = 1200)
c <- outer(x, y, function(a, b) complex(real = a, imaginary = b))
z <- c
nM <- matrix(0, length(x), length(y))

for (i in 1:60) {
  z <- z^2 + c
  nM[nM == 0 & abs(z) > 2] <- i
}

# Note that the black areas are actually part of the Mandelbrot set
# The boundary of the Mandelbrot set is a fractal curve
# No matter how much you zoom in, the boundary stays "rough" 
image(x, y, nM, col = hcl.colors(50, "Inferno"), useRaster = TRUE)

git config --global user.email "sofieboon2005@gmail.com"
git config --global user.name "s0fieb00n"

# ---- Nienke ----
k <- complex(real = -0.8, imaginary = 0.156)  # Nienke parameter
z <- c
nJ <- matrix(0, length(x), length(y))

for (i in 1:60) {
  z <- z^2 + k
  nJ[nJ == 0 & abs(z) > 2] <- i
}

# Plot
par(mfrow = c(1, 2), mar = c(1, 1, 2, 1))
image(x, y, nM, col = hcl.colors(50, "Inferno"),
      main = "Mandelbrot", useRaster = TRUE)
image(x, y, nJ, col = hcl.colors(50, "Inferno"),
      main = paste("Nienke, c =", k), useRaster = TRUE)
