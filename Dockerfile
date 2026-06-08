FROM htb_blinded:latest
#RUN apt-get update --fix-missing && \
# apt-get install -y socat python3 && \
# rm -rf /var/lib/apt/lists/*
#RUN groupadd -r ctf && useradd -r -g ctf ctf

#COPY challenge/ /home/ctf/
#RUN chmod 555 /home/ctf/blinded /home/ctf/ld-2.35.so
#RUN chmod 444 /home/ctf/libc.so.6
#RUN chmod 400 /home/ctf/server.py

RUN apt-get update --fix-missing
RUN apt-get install -y gdb 
RUN apt-get install -y nano wget curl net-tools file
RUN apt-get install -y python3 python3-pip python3-dev git libssl-dev libffi-dev build-essential
RUN python3 -m pip install --upgrade pip
RUN python3 -m pip install --upgrade pwntools

RUN sh -c 'cd /home/ctf; git clone https://github.com/pwndbg/pwndbg.git'
# PWN Tools commit 29 Jun 2025
RUN sh -c 'cd /home/ctf/pwndbg; git reset --hard e6dacb29df9103ab6547a654013643c84e20ea11'
RUN sh -c 'cd /home/ctf/pwndbg; ./setup.sh'

RUN apt remove -y libc6-dbg
RUN apt remove -y libc6-dbg:i386
COPY libc6-dbg_2.35-0ubuntu3.1_amd64.deb /root/libc6-dbg_2.35-0ubuntu3.1_amd64.deb
RUN dpkg -i --ignore-depends=libc6 /root/libc6-dbg_2.35-0ubuntu3.1_amd64.deb
#COPY pwndbg_2026.02.18_amd64.deb /root/pwndbg_2026.02.18_amd64.deb
#RUN dpkg -i /root/pwndbg_2026.02.18_amd64.deb
RUN sh -c 'cp /usr/lib/x86_64-linux-gnu/libc.so.6 /usr/lib/x86_64-linux-gnu/libc.so.6.bak'
RUN sh -c 'cp /usr/lib/x86_64-linux-gnu/ld-linux-x86-64.so.2 /usr/lib/x86_64-linux-gnu/ld-linux-x86-64.so.2.bak'

RUN sh -c 'cp -rf /home/ctf/libc.so.6 /usr/lib/x86_64-linux-gnu/libc.so.6'
RUN sh -c 'cp -rf /home/ctf/ld-2.35.so /usr/lib/x86_64-linux-gnu/ld-linux-x86-64.so.2'

#WORKDIR /home/ctf
#EXPOSE 1337
#ENTRYPOINT ["socat", "tcp-l:1337,reuseaddr,fork", "EXEC:python3 server.py,stderr"]
