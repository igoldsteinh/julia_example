using StatsPlots
using Turing

@model function beta_binomial(y)
    p ~ Beta(2,2)

    for i in eachindex(y)
        y[i] ~ Binomial(50, p)
    end
end 

data = rand(Binomial(50, 0.8), 10)
model = beta_binomial(data)

prior_samples = sample(model, Prior(), 1000)
posterior_samples = sample(model, NUTS(), 1000)

histogram(prior_samples[:p]; normalize=:pdf, label = "Prior")
histogram!(posterior_samples[:p]; normalize=:pdf, label = "Posterior")
vline!([0.8]; label = "Truth", color = :black, linewidth = 4)
xlabel!("p")
ylabel!("Density")