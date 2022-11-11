#define CGAL_EIGEN3_ENABLED

#include <CGAL/config.h>
#include <CGAL/Epick_d.h>
#include <CGAL/Delaunay_triangulation.h>
#include <iostream>
#include <string>
#include <vector>
#include <fstream>
#include <chrono>

int main()
{
  // problem dims
  const int d = 4;
  int n = 2000;

  // File pointer
  std::fstream fin;
  fin.open("4D_data_1.csv", std::ios::in);

  // Create a dD Delaunay triangulation object named "T"
  typedef CGAL::Delaunay_triangulation<CGAL::Epick_d<
                                       CGAL::Dimension_tag<d> > > T;
  T dt(d);
  // Create a d-dimensional dataset with room for n points
  std::vector<T::Point> points;
  points.reserve(n);
  // Create temp variables for storing data
  std::vector<std::string> row;
  std::string line, word;
  double *tempPt = new double[d];
  // Read the Data from the file as String Vector
  // and insert data points into a CGAL "Points" vector
  for (int i = 0; i < n; ++i) {
    // read an entire row and
    // store it in a string variable 'line'
    row.clear();
    std::getline(fin, line);
    // used for breaking words
    std::stringstream s(line);
    // read every column data of a row and
    // store it in a string variable, 'word'
    while (std::getline(s, word, ' ')) {
        // add all the column data
        // of a row to a vector
        row.push_back(word);
    }
    // convert string to float and add to point array
    for (int j=0; j<d; j++) {
      tempPt[j] = std::stod(row[j]);
    }
    // add point array to vector
    T::Point p(&tempPt[0], &tempPt[d]);
    points.push_back(p);
  }

//  // Define dummy data set of 8 pts in 7 dims
//  double pointsIn[][7] = {
//    { 42.89, 0, 60.55, 30.72, 0, 0, 0 },
//    { 45.65, 50.83, 50.37, 16.13, 0, 0, 0 },
//    { 79.06, 57.84, 61.59, 2.52, 0, 0, 0 },
//    { 44.47, 39.46, 39.53, 28.72, 0, 0, 0 },
//    { 0, 100, 0, 0, 100, 0, 53.47 },
//    { 66.95, 100, 33.6, 0, 0, 0, 0 },
//    { 42.89, 0, 0, 30.72, 100, 0, 53.47 },
//    { 100, 100, 100, 100, 100, 100, 100 }
//  };
//
//  // Create a 7d Delaunay triangulation object named "T"
//  typedef CGAL::Delaunay_triangulation<CGAL::Epick_d<
//                                       CGAL::Dimension_tag<7> > >      T;
//  T dt(7);
//
//  // Insert data points into a CGAL "Points" vector
//  std::vector<T::Point> points;
//  points.reserve(8);
//  for (int j = 0; j < 8; ++j) {
//    T::Point p(&pointsIn[j][0], &pointsIn[j][7]);
//    points.push_back(p);
//  }

  // Define local variables to hold num pts inserted, and pointers to
  // start and end of the points variable dataset
  int num_pts;
  std::vector<T::Point>::iterator start_it = points.begin();
  std::vector<T::Point>::iterator end_it = points.end();

  // Time innserting all points into the Delaunay graph
  auto start = std::chrono::high_resolution_clock::now();
  num_pts = dt.insert(start_it, end_it);
  auto stop = std::chrono::high_resolution_clock::now();
  auto duration = std::chrono::duration_cast<std::chrono::seconds>(
                                                                stop - start);
 
  // Print confirmation
  printf("Inserted %d points in %ld seconds.\n", num_pts, duration.count());
  return 0;
}
