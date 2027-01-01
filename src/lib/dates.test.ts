import { describe, expect, test } from "vitest";

import {
  briefingSlotInJakarta,
  currentMonthInJakarta,
  isMonthValue,
  monthRange,
  shiftMonth,
  todayInJakarta,
  weekStartMondayInJakarta,
} from "@/lib/dates";

describe("zona waktu Asia/Jakarta", () => {
  test("pergantian hari mengikuti Jakarta, bukan UTC", () => {
    const beforeMidnightJakarta = new Date("2026-12-31T16:30:00.000Z");
    const afterMidnightJakarta = new Date("2026-12-31T17:30:00.000Z");

    expect(todayInJakarta(beforeMidnightJakarta)).toBe("2026-12-31");
    expect(todayInJakarta(afterMidnightJakarta)).toBe("2027-01-01");
    expect(currentMonthInJakarta(afterMidnightJakarta)).toBe("2027-01");
  });
});

describe("isMonthValue", () => {
  test("menerima bulan kalender yang valid", () => {
    expect(isMonthValue("2026-12")).toBe(true);
    expect(isMonthValue("2026-01")).toBe(true);
  });

  test("menolak format atau bulan di luar 01-12", () => {
    expect(isMonthValue("2026-13")).toBe(false);
    expect(isMonthValue("2026-00")).toBe(false);
    expect(isMonthValue("2026-12-01")).toBe(false);
    expect(isMonthValue("26-01")).toBe(false);
  });
});

describe("monthRange", () => {
  test("Februari tahun kabisat berakhir tanggal 29", () => {
    expect(monthRange("2028-02")).toEqual({
      start: "2028-02-01",
      end: "2028-02-29",
    });
  });

  test("Februari tahun biasa berakhir tanggal 28", () => {
    expect(monthRange("2027-02")).toEqual({
      start: "2027-02-01",
      end: "2027-02-28",
    });
  });

  test("menolak bulan tidak valid", () => {
    expect(() => monthRange("2026-13")).toThrow(/YYYY-MM/);
  });
});

describe("shiftMonth", () => {
  test("pergantian bulan dari Desember ke Januari", () => {
    expect(shiftMonth("2026-12", 1)).toBe("2027-01");
    expect(shiftMonth("2027-01", -1)).toBe("2026-12");
  });
});

describe("briefing dan minggu", () => {
  test("slot briefing mengikuti jam Jakarta", () => {
    expect(briefingSlotInJakarta(new Date("2027-01-01T00:30:00.000Z"))).toBe(
      "pagi",
    );
    expect(briefingSlotInJakarta(new Date("2027-01-01T09:30:00.000Z"))).toBe(
      "sore",
    );
    expect(briefingSlotInJakarta(new Date("2026-12-31T23:30:00.000Z"))).toBe(
      null,
    );
  });

  test("minggu dimulai Senin menurut tanggal Jakarta", () => {
    expect(weekStartMondayInJakarta(new Date("2027-01-01T03:00:00.000Z"))).toBe(
      "2026-12-28",
    );
  });
});
