#define CGAL_EIGEN3_ENABLED

#include <CGAL/config.h>
#include <CGAL/Epick_d.h>
#include <CGAL/Delaunay_triangulation.h>

int main()
{
  // Define dummy data set of 8 pts in 7 dims
  double pointsIn[][7] = {
    { 42.89, 0, 60.55, 30.72, 0, 0, 0 },
    { 45.65, 50.83, 50.37, 16.13, 0, 0, 0 },
    { 79.06, 57.84, 61.59, 2.52, 0, 0, 0 },
    { 44.47, 39.46, 39.53, 28.72, 0, 0, 0 },
    { 0, 100, 0, 0, 100, 0, 53.47 },
    { 66.95, 100, 33.6, 0, 0, 0, 0 },
    { 42.89, 0, 0, 30.72, 100, 0, 53.47 },
    { 100, 100, 100, 100, 100, 100, 100 }
  };

  // Create a 7d Delaunay triangulation object named "T"
  typedef CGAL::Delaunay_triangulation<CGAL::Epick_d<
                                       CGAL::Dimension_tag<7> > >      T;
  T dt(7);

  // Insert data points into a CGAL "Points" vector
  std::vector<T::Point> points;
  points.reserve(8);
  for (int j = 0; j < 8; ++j) {
    T::Point p(&pointsIn[j][0], &pointsIn[j][7]);
    points.push_back(p);
  }

  // Define local variables to hold num pts inserted, and pointers to
  // start and end of the points variable dataset
  int num_pts;
  std::vector<T::Point>::iterator start_it = points.begin();
  std::vector<T::Point>::iterator end_it = points.end();

  // Insert all points into the Delaunay graph
  num_pts = dt.insert(start_it, end_it);
 
  // Print confirmation
  printf("Inserted %d points.\n", num_pts);
  return 0;
}
