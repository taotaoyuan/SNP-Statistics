awk '
{
    # 统计碱基种类
    delete s
    for(i=2; i<=NF; i+=2) if($i~/^[ATCG]$/) s[$i] = 1
    
    # 构建碱基组合字符串
    base_comb = ""
    if ("A" in s) base_comb = base_comb (base_comb ? "/A" : "A")
    if ("C" in s) base_comb = base_comb (base_comb ? "/C" : "C")
    if ("G" in s) base_comb = base_comb (base_comb ? "/G" : "G")
    if ("T" in s) base_comb = base_comb (base_comb ? "/T" : "T")
    
    base_count = length(s)
    
    # 判断突变类型
    purine = ("A" in s) || ("G" in s)
    pyrimidine = ("C" in s) || ("T" in s)
    
    if (purine && pyrimidine) type = "Transversion"
    else if (purine || pyrimidine) type = "Transition"
    else type = "No_mutation"
    
    print $0, base_count, type, base_comb
}' snp.txt >>out.txt
