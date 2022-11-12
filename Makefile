
all : data-files/4d_data_1.csv delgraph-experiments/delaunay_graph_test_s cgal-experiments/cgal_test_2d

delgraph-experiments/delaunay_graph_test_s :
	cd delgraph-experiments && make

cgal-experiments/cgal_test_2d :
	cd cgal-experiments && make

data-files/4d_data_1.csv : data-files/generate_data.py
	cd data-files && python3 generate_data.py

clean :
	cd data-files && rm -rf *.csv __pycache__
	cd delgraph-experiments && make clean
	cd cgal-experiments && make clean
