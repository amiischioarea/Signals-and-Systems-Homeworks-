function y = autocorr_2(x, N, M)

if length(x) < M + N
    y = [];
    return
end

y = zeros(1, N);

  for n = 0:N-1
    for k = 1:M
        y(n+1) = y(n+1) + x(k) * x(k+n);
    end

    y(n+1) = y(n+1) / M;  
  end
end
