CGALPATH = ../../cgal

all : 4d-graph/test_cgal_4d 8d-graph/test_cgal_8d 12d-graph/test_cgal_12d 16d-graph/test_cgal_16d 20d-graph/test_cgal_20d 12d-graph/test_cgal_12d 

4d-graph/test_cgal_4d : 4d-graph/test_cgal_4d.cpp
	cd 4d-graph && $(CGALPATH)/Scripts/scripts/cgal_create_CMakeLists -s test_cgal_4d && cmake -DCGAL_DIR=$(CGALPATH) -DCMAKE_BUILD_TYPE=Release . && make

8d-graph/test_cgal_8d : 8d-graph/test_cgal_8d.cpp
	cd 8d-graph && $(CGALPATH)/Scripts/scripts/cgal_create_CMakeLists -s test_cgal_8d && cmake -DCGAL_DIR=$(CGALPATH) -DCMAKE_BUILD_TYPE=Release . && make

12d-graph/test_cgal_12d : 12d-graph/test_cgal_12d.cpp
	cd 12d-graph && $(CGALPATH)/Scripts/scripts/cgal_create_CMakeLists -s test_cgal_12d && cmake -DCGAL_DIR=$(CGALPATH) -DCMAKE_BUILD_TYPE=Release . && make

12d-graph-small/test_cgal_12d : 12d-graph-small/test_cgal_12d.cpp
	cd 12d-graph-small && $(CGALPATH)/Scripts/scripts/cgal_create_CMakeLists -s test_cgal_12d && cmake -DCGAL_DIR=$(CGALPATH) -DCMAKE_BUILD_TYPE=Release . && make

16d-graph/test_cgal_16d : 16d-graph/test_cgal_16d.cpp
	cd 16d-graph && $(CGALPATH)/Scripts/scripts/cgal_create_CMakeLists -s test_cgal_16d && cmake -DCGAL_DIR=$(CGALPATH) -DCMAKE_BUILD_TYPE=Release . && make

20d-graph/test_cgal_20d : 20d-graph/test_cgal_20d.cpp
	cd 20d-graph && $(CGALPATH)/Scripts/scripts/cgal_create_CMakeLists -s test_cgal_20d && cmake -DCGAL_DIR=$(CGALPATH) -DCMAKE_BUILD_TYPE=Release . && make

clean :
	rm -rf 4d-graph/CMakeCache.txt 4d-graph/CMakeLists.txt 4d-graph/Makefile 4d-graph/CMakeFiles 4d-graph/CMakeLists.txt.bak 4d-graph/cmake_install.cmake 4d-graph/test_cgal_4d
	rm -rf 8d-graph/CMakeCache.txt 8d-graph/CMakeLists.txt 8d-graph/Makefile 8d-graph/CMakeFiles 8d-graph/CMakeLists.txt.bak 8d-graph/cmake_install.cmake 8d-graph/test_cgal_8d
	rm -rf 12d-graph/CMakeCache.txt 12d-graph/CMakeLists.txt 12d-graph/Makefile 12d-graph/CMakeFiles 12d-graph/CMakeLists.txt.bak 12d-graph/cmake_install.cmake 12d-graph/test_cgal_12d
	rm -rf 12d-graph-small/CMakeCache.txt 12d-graph-small/CMakeLists.txt 12d-graph-small/Makefile 12d-graph-small/CMakeFiles 12d-graph-small/CMakeLists.txt.bak 12d-graph-small/cmake_install.cmake 12d-graph-small/test_cgal_12d
	rm -rf 16d-graph/CMakeCache.txt 16d-graph/CMakeLists.txt 16d-graph/Makefile 16d-graph/CMakeFiles 16d-graph/CMakeLists.txt.bak 16d-graph/cmake_install.cmake 16d-graph/test_cgal_16d
	rm -rf 20d-graph/CMakeCache.txt 20d-graph/CMakeLists.txt 20d-graph/Makefile 20d-graph/CMakeFiles 20d-graph/CMakeLists.txt.bak 20d-graph/cmake_install.cmake 20d-graph/test_cgal_20d
