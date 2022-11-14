CGALPATH = CGALPATH

all : 2d-graph/test_cgal_2d 4d-graph/test_cgal_4d 6d-graph/test_cgal_6d 8d-graph/test_cgal_8d 10d-graph/test_cgal_10d

2d-graph/test_cgal_2d : 2d-graph/test_cgal_2d.cpp
	cd 2d-graph && $(CGALPATH)/Scripts/scripts/cgal_create_CMakeLists -s test_cgal_2d && cmake -DCGAL_DIR=$(CGALPATH) -DCMAKE_BUILD_TYPE=Debug . && make

4d-graph/test_cgal_4d : 4d-graph/test_cgal_4d.cpp
	cd 4d-graph && $(CGALPATH)/Scripts/scripts/cgal_create_CMakeLists -s test_cgal_4d && cmake -DCGAL_DIR=$(CGALPATH) -DCMAKE_BUILD_TYPE=Release . && make

6d-graph/test_cgal_6d : 6d-graph/test_cgal_6d.cpp
	cd 6d-graph && $(CGALPATH)/Scripts/scripts/cgal_create_CMakeLists -s test_cgal_6d && cmake -DCGAL_DIR=$(CGALPATH) -DCMAKE_BUILD_TYPE=Release . && make

8d-graph/test_cgal_8d : 8d-graph/test_cgal_8d.cpp
	cd 8d-graph && $(CGALPATH)/Scripts/scripts/cgal_create_CMakeLists -s test_cgal_8d && cmake -DCGAL_DIR=$(CGALPATH) -DCMAKE_BUILD_TYPE=Release . && make

10d-graph/test_cgal_10d : 10d-graph/test_cgal_10d.cpp
	cd 10d-graph && $(CGALPATH)/Scripts/scripts/cgal_create_CMakeLists -s test_cgal_10d && cmake -DCGAL_DIR=$(CGALPATH) -DCMAKE_BUILD_TYPE=Release . && make

clean :
	rm -rf 2d-graph/CMakeCache.txt 2d-graph/CMakeLists.txt 2d-graph/Makefile 2d-graph/CMakeFiles 2d-graph/CMakeLists.txt.bak 2d-graph/cmake_install.cmake 2d-graph/test_cgal_2d
	rm -rf 4d-graph/CMakeCache.txt 4d-graph/CMakeLists.txt 4d-graph/Makefile 4d-graph/CMakeFiles 4d-graph/CMakeLists.txt.bak 4d-graph/cmake_install.cmake 4d-graph/test_cgal_4d
	rm -rf 6d-graph/CMakeCache.txt 6d-graph/CMakeLists.txt 6d-graph/Makefile 6d-graph/CMakeFiles 6d-graph/CMakeLists.txt.bak 6d-graph/cmake_install.cmake 6d-graph/test_cgal_6d
	rm -rf 8d-graph/CMakeCache.txt 8d-graph/CMakeLists.txt 8d-graph/Makefile 8d-graph/CMakeFiles 8d-graph/CMakeLists.txt.bak 8d-graph/cmake_install.cmake 8d-graph/test_cgal_8d
	rm -rf 10d-graph/CMakeCache.txt 10d-graph/CMakeLists.txt 10d-graph/Makefile 10d-graph/CMakeFiles 10d-graph/CMakeLists.txt.bak 10d-graph/cmake_install.cmake 10d-graph/test_cgal_10d
