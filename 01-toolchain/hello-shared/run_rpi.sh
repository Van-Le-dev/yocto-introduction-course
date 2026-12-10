{
   echo '### uname -m'
   uname -m

   echo '### file hello'
   file hello

   echo '### file libmessage.so'
   file libmessage.so

   echo '### Run binary'
   LD_LIBRARY_PATH=. ./hello

   echo "Exit status: $?"
} 2>&1 | tee rpi_exec.log

