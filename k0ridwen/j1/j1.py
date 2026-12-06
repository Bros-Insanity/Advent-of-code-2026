lines = []
st = {}
with open("input.txt", 'r') as f:
    lines = f.readlines()
    
for l in lines:
    x = int(l.strip())
    if x in st.keys():
        st[x] += 1
    else:
        st[x] = 1

srt = list(dict(sorted(st.items(), key=lambda item: item[1])).keys())
print(srt[-1] * srt[-2] * srt[-3]) # solution partie 1
print(srt[0] * srt[1] * srt[2]) # solution partie 2