using System;
using System.IO;
using System.IO.Compression;
using System.Text;
using System.Text.RegularExpressions;

class Program {
    static void Main() {
        byte[] pdf = File.ReadAllBytes(@"docs/LusailGSS Employee management Mobile APP Documentation.pdf");
        StringBuilder sb = new StringBuilder();
        
        int pos = 0;
        while (pos < pdf.Length) {
            int streamIdx = IndexOf(pdf, Encoding.ASCII.GetBytes("stream"), pos);
            if (streamIdx == -1) break;
            
            int start = streamIdx + 6;
            if (pdf[start] == 13) start++;
            if (pdf[start] == 10) start++;
            
            int endIdx = IndexOf(pdf, Encoding.ASCII.GetBytes("endstream"), start);
            if (endIdx == -1) break;
            
            int len = endIdx - start;
            byte[] data = new byte[len];
            Array.Copy(pdf, start, data, 0, len);
            
            try {
                if (data.Length > 2 && data[0] == 0x78) {
                    using (var ms = new MemoryStream(data, 2, data.Length - 2))
                    using (var ds = new DeflateStream(ms, CompressionMode.Decompress))
                    using (var outMs = new MemoryStream()) {
                        ds.CopyTo(outMs);
                        string str = Encoding.UTF8.GetString(outMs.ToArray());
                        // Extract text operators or readable strings
                        var matches = Regex.Matches(str, @"\(([^()]+)\)");
                        foreach (Match m in matches) {
                            if (m.Groups[1].Value.Length > 1) {
                                sb.AppendLine(m.Groups[1].Value);
                            }
                        }
                        sb.AppendLine("--- PAGE/SECTION BREAK ---");
                    }
                }
            } catch {}
            
            pos = endIdx + 9;
        }
        File.WriteAllText(@"docs/pdf_clean_text.txt", sb.ToString());
    }

    static int IndexOf(byte[] array, byte[] pattern, int offset) {
        for (int i = offset; i <= array.Length - pattern.Length; i++) {
            bool match = true;
            for (int j = 0; j < pattern.Length; j++) {
                if (array[i + j] != pattern[j]) { match = false; break; }
            }
            if (match) return i;
        }
        return -1;
    }
}
