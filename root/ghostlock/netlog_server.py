import socket, sys, time, pathlib
port = int(sys.argv[1]) if len(sys.argv) > 1 else 47777
out = pathlib.Path(sys.argv[2] if len(sys.argv) > 2 else str(pathlib.Path(__file__).with_name('netlog.txt')))
srv = socket.socket(); srv.setsockopt(socket.SOL_SOCKET, socket.SO_REUSEADDR, 1)
srv.bind(('127.0.0.1', port)); srv.listen(8)
with out.open('a', buffering=1) as f:
    f.write(f"{time.strftime('%H:%M:%S')} LISTENING {port}\n")
    while True:
        c, addr = srv.accept()
        f.write(f"{time.strftime('%H:%M:%S')} CONNECT {addr}\n")
        buf = b''
        try:
            while True:
                d = c.recv(65536)
                if not d: break
                buf += d
                while b'\n' in buf:
                    line, buf = buf.split(b'\n', 1)
                    f.write(f"{time.strftime('%H:%M:%S')} {line.decode('utf-8','replace')}\n")
        except OSError:
            pass
        f.write(f"{time.strftime('%H:%M:%S')} DISCONNECT\n")
        c.close()
