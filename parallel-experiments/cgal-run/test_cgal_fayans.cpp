#define CGAL_EIGEN3_ENABLED

#include <CGAL/config.h>
#include <CGAL/Epick_d.h>
#include <CGAL/Delaunay_triangulation.h>
#include <iostream>
#include <string>
#include <boost/algorithm/string/erase.hpp>
#include <vector>
#include <fstream>
#include <chrono>

int main()
{
  // problem dims
  const int d = 8;
  const int N = 1510;

  // Declare the filename and pointer
  std::string filename = ""; // filename is the filename
  std::fstream fin; // fin is the file pointer
  // Define local variables to hold num pts inserted, and pointers to
  // start and end of the points variable dataset
  int num_pts;
  std::chrono::time_point<std::chrono::high_resolution_clock> start, stop;
  std::chrono::duration<double> dur;

  // Declare a 8D Delaunay triangulation object named "T8"
  typedef CGAL::Delaunay_triangulation<CGAL::Epick_d<
                                       CGAL::Dimension_tag<8> > > T8;
  // Declare iterators to mark positions in the dataset to add from
  std::vector<T8::Point>::iterator start_it;
  std::vector<T8::Point>::iterator end_it;

  // Create a d-dimensional dataset object with room for N points
  std::vector<T8::Point> points;
  points.reserve(N);

  // Create temp variables for storing data
  std::vector<std::string> row;
  std::string line, word;

  // Print file headers
  FILE *outFile = fopen("cgal_results_fayans.csv", "w");
  fprintf(outFile, "1\n");
  fclose(outFile);

  // Repeate for 1 iterations
  int num_iter = 1;
    // Open the appropriate file
    filename = "../../data-files/homogeneous_fayans_pf.csv";
    fin.open(filename, std::ios::in);

    // Read the Data from the file as String Vector
    // and insert data points into a CGAL "Points" vector
    for (int i = 0; i < N; ++i) {
      // read an entire row and
      // store it in a string variable 'line'
      row.clear();
      std::getline(fin, line);
      // used for breaking words
      std::stringstream s(line);
      // read every column data of a row and
      // store it in a string variable, 'word'
      while (std::getline(s, word, ',')) {
          // add all the column data
          // of a row to a vector
          row.push_back(word);
      }
      // convert string to float and add to point array
      double *tempPt = new double[d];
      for (int j=0; j<d; j++) {
        // strip various whitespace characters from row[j]
        boost::algorithm::erase_all(row[j], "^M");
        boost::algorithm::erase_all(row[j], " ");
        boost::algorithm::erase_all(row[j], "\n");
        // std::cout << row[j] << std::endl; // DEBUG line
        tempPt[j] = std::stod(row[j]);
      }
      // add point array to vector
      T8::Point p(&tempPt[0], &tempPt[d]);
      points.push_back(p);
    }
    fin.close();

    // Time inserting all N points into the Delaunay graph
    int n = N;
      // Create a new empty triangulation
      T8 dt(d);
      start_it = points.begin();
      // Set end marker by advancing n locations forward
      end_it = points.begin();
      std::advance(end_it, n);
      // Time insertion of n points
      start = std::chrono::high_resolution_clock::now();
      num_pts = dt.insert(start_it, end_it);
      stop = std::chrono::high_resolution_clock::now();
      dur = std::chrono::duration_cast<std::chrono::milliseconds>(stop - start);

      // Print warnings
      if (num_pts != n)
        printf("WARNING: %d pts given but only %d were inserted", n, num_pts);
 
      // Print output
      outFile = fopen("cgal_results_fayans.csv", "a");
      fprintf(outFile, "%lf", dur.count());
      fclose(outFile);
  return 0;
}
