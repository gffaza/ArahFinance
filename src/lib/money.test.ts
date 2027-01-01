import { describe, expect, test } from "vitest";

import {
  allocateByWeight,
  appendAmountDigits,
  digitsToAmount,
  formatRupiah,
} from "@/lib/money";

describe("formatRupiah", () => {
  test("memformat rupiah positif dan negatif", () => {
    expect(formatRupiah(15000)).toBe("Rp15.000");
    expect(formatRupiah(-15000)).toBe("-Rp15.000");
    expect(formatRupiah(0)).toBe("Rp0");
  });

  test("menolak nilai pecahan", () => {
    expect(() => formatRupiah(15000.5)).toThrow(/bilangan bulat/);
  });
});

describe("digit keypad helpers", () => {
  test("mengubah digit menjadi integer", () => {
    expect(digitsToAmount("15000")).toBe(15000);
    expect(appendAmountDigits("15", "000")).toBe("15000");
    expect(appendAmountDigits("0", "5")).toBe("5");
  });
});

describe("allocateByWeight", () => {
  test("membagi integer tanpa float dan menjaga total", () => {
    expect(allocateByWeight(100, [1, 1, 1])).toEqual([34, 33, 33]);
    expect(allocateByWeight(100, [1, 1, 1]).reduce((sum, n) => sum + n, 0)).toBe(
      100,
    );
  });
});
