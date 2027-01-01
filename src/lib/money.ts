const rupiahFormatter = new Intl.NumberFormat("id-ID");

export function assertIntegerRupiah(amount: number) {
  if (!Number.isInteger(amount)) {
    throw new Error("Nilai rupiah harus bilangan bulat.");
  }
}

export function formatRupiah(amount: number) {
  assertIntegerRupiah(amount);
  const formatted = rupiahFormatter.format(Math.abs(amount));
  return amount < 0 ? `-Rp${formatted}` : `Rp${formatted}`;
}

export function digitsToAmount(digits: string) {
  if (!digits) {
    return 0;
  }

  if (!/^\d+$/.test(digits)) {
    throw new Error("Input jumlah hanya boleh berisi digit.");
  }

  return Number(digits);
}

export function appendAmountDigits(
  current: string,
  next: string,
  maxDigits = 12,
) {
  if (next && !/^\d+$/.test(next)) {
    throw new Error("Input jumlah hanya boleh berisi digit.");
  }

  const combined = `${current}${next}`.replace(/^0+(?=\d)/, "");
  return combined.slice(0, maxDigits);
}

export function allocateByWeight(total: number, weights: number[]) {
  assertIntegerRupiah(total);

  if (weights.some((weight) => !Number.isInteger(weight) || weight < 0)) {
    throw new Error("Bobot alokasi harus bilangan bulat tidak negatif.");
  }

  const weightTotal = weights.reduce((sum, weight) => sum + weight, 0);

  if (weightTotal === 0) {
    return weights.map(() => 0);
  }

  const raw = weights.map((weight) => Math.floor((total * weight) / weightTotal));
  let remainder = total - raw.reduce((sum, value) => sum + value, 0);
  const result = [...raw];

  for (let index = 0; remainder > 0; index = (index + 1) % result.length) {
    if (weights[index] === 0) {
      continue;
    }

    result[index] += 1;
    remainder -= 1;
  }

  return result;
}
