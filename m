Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797847221;
	b=SOJ4pVu0rKE+UAYLxZRDglQ4+p0KCon1mq5bIWGHIUC+PrlbMu///cn+aEm4Kq87A2n9
	 Tx1cDJzcHHPvAI0f5OirlHdne2rBdNeQ+rCnk/STGX50DqEsChDAQ7jrhF8tBoIoPA+mW
	 f/d4GNRgavNxnCKixjIwlFfHj3kdCHpvHfBhZAqg0Q6d3ES0p9VtNiDL0+E5/WXzNb/Zc
	 ttV4F8Go+Sy+iQSsJf3NaQnoD+rtcdzO6czGLolYI7LZ8PqQZ1mcqa0mxnJ7rdQYE89lU
	 Zqq0APklKDDbGenT/62SY4+y5kUzvvE1PuiuHL6KnvBVXv7sbSsp5RGRDB0e+J6nttw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797847221;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=HnNr4bZHf5f0hd6wJSrxYA4L+RPYvxcze3rrNV1cmrI=;
	b=vjsQWEnJkuRPtuzUxcn2zfGd38j/Ft1CxTVr0fbiO7/nDZr2kZYKKDGS3G+KtIZnkjbj
	 WG16aEndbBtDqCxBW4ySnZPaHue2KMQfxhC1hFusjSkN7arADzhxMur3BGg8jOpNjMv1R
	 3lpTVo2gTwWafQqEEIbS1b+x0p+kLpA1Jwen7J4z+nThsA2ZwaU+Akrrsd4UCnZrPRfhQ
	 j7nj5wJ7O6b2ulJ5bsj6JP0ExU0sBHeBoUMoJ5FG9REjXPE/3IWRc2BO1gfk7RfGrdgw2
	 Y9BLwnk/kZlIg6grEIcjIbczd2OJlvJ0LXxL8bDr9ElchH3s11x4vS8mHyeenC/wWMw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Qm3h9lBg;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.53
Received: from mail-ot1-f53.google.com (mail-ot1-f53.google.com [209.85.210.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51C8A606A31A
	for <syzbot@lists.linux.dev>; Mon, 21 Dec 2026 10:00:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 51C8A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Qm3h9lBg
Received: by mail-ot1-f53.google.com with SMTP id 46e09a7af769-86653b3fa1aso515438a34.2
        for <syzbot@lists.linux.dev>; Mon, 21 Dec 2026 02:00:21 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797847220; cv=none;
        d=google.com; s=arc-20260327;
        b=muaI3OInX53kNmnGtrV3woSpK7mCWJ2u8wkBpJkJkW0xfSpQK+rTJzoQDR08kFoFkP
         cxUPvLCVrtYLoxY32nvyCpH/W3abizOexCsRlqUKSNEIWgLQFvdI92XrnZF34zziCru+
         qefJkDj0lhZuU6gaGkSiyaDyAKPROf/baVhfK+5C5B1UV2p/aGCvHfZYztBqeYym9WKW
         mf8a29/vAfBkFKV+8lsDENBQGBYB5PZ0JwNbn6E7zsC44VuuwNPSwxOwTrXzZseGRLM+
         BrDIVHpomITmRPCHUuERTgLBoPnZJOPtSRD7OeSbsnJ1E7+i2fyHq/7wIcfZZyM2ZmAz
         VnSw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=HnNr4bZHf5f0hd6wJSrxYA4L+RPYvxcze3rrNV1cmrI=;
        fh=SThg5B0gL8RsFfHUDfgxco4x+LKN6KbjzvmI0jw+YSo=;
        b=YQfsYObaq1uQI4luz9j/yDIwCLRaVy5GuNiSOJMuobw7dygt643tG9+zgw35Gc3ZNW
         URPSUbsUOBrkUm/yWZE7k/pCdj1wwp9aYf7S/qCfpqlZymCYlqplPaHH57Gq1jXFcQYU
         fkMjMFPWaqWo1PBIfUN/cLp3KjldVsyUyFnadMPjPr8ce+AAE96tSDm0rXVd5xy8/OGH
         BwOMJOAnZrNlPnZQxfLBqAkgK/FpLwdy88BT/XDztb46uMIuj9OsW2moqSVUjqggqe5h
         0jWhQDRTEZqqX69F2UrAaSZ1jADNtkUo3Q1nNq36XShPFbWV32qulCA6bh26GQHF7Nwi
         U+cA==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797847220; x=1798452020; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=HnNr4bZHf5f0hd6wJSrxYA4L+RPYvxcze3rrNV1cmrI=;
        b=Qm3h9lBgQM1pptYeCApfBVmVrQ1Rl9PKXwYvmEXT7HS7O8Yz5pJW8swtHlryPTJVTG
         HxbokjuKJmdBFGMz8TOnVVwPY3T9gg7j39BN+6yEONZHkuI9WEFeWFipr4k2OVaT9ySN
         MMDOPZvqy6lJG996VaSjTHFmxSWK73oUFkXR2Cc4nm7WatPoZcS+DPmMSZ6MsJtQk56e
         uAJiyVRyXdUxbIV677hQAX8eDANHdMVwKs7mlCD85gL/xvLA2wyFs3uVWlW0rcxLmZYb
         9NqStLDp1QHGvbnffPYtQi1ss4J/Wu4MIGpaiwKKXWWNj9njv8q1JZg7PL8vqJlkem4c
         dJqA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797847220; x=1798452020;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HnNr4bZHf5f0hd6wJSrxYA4L+RPYvxcze3rrNV1cmrI=;
        b=Qu2iGYF8L8ZTNd3bHQRIijVPOn51E8b442y6n1p0qAMIg47doYXRnA4AVxih2OEatI
         18wcIL0pQfIbfn54Xo+BibbJz/ndAp+thb9MIREfzzp1LGr5XpJ5+pJ/5bfmUSUs5h0A
         J8iq1rjo/9hV4CcXngDVKDz+tYqMkmC+Y9vb6S5JonM3NfVW4WzAToTZvfUuwrjt81Or
         czdIBei5GLAqaFW36FLvbemPAeI5mPXzhWzJvpQ2xI+1KvMzr+EIZHHzWwJf9yplLMYf
         4kw2uKJ2dzS+3v2t2O88B5Cn5ic2cboGSvQtZSOAfJZC3tDLVlaQKJsD/0vVEO4nf7aK
         maKA==
X-Forwarded-Encrypted: i=1; AL+hErFJQr2PRWlNT7SnFTC/YCR2SSOyDh9fXcFqvlsesX7/HZNrmwEtTu+psksniYv+zXv2B+ylTvw=@lists.linux.dev
X-Gm-Message-State: AB4q+uHRQznQZqdYlRomtrUOQrTMmU+1cXRmiI/g1AU+OKe/RYQ/xP6A
	Ws1z7NWErFYiHyieeC/wPCMSqdymDf75AlPXx199PbuY0k2rf2R7LataLe7AnuN5qmKS4aqWaKc
	qspjpO/kAQfh2D2Am3vwGF/LMMgdMalQFRJ0leSpR
X-Gm-Gg: AZFdTZejIPHYiS+ZSv9RTqhBpjU01Sk5P/ikGRK+RICCESDSM9KkyfHZjLgPes+rQ/N
	eP/nlt4o404ZhX9POX2Z8u+9QY6ATdyKtdNWNwC5+Cr8P1OdrUxkYroLCHxV5Keqj4VR0LyEyN0
	7SicgP++HBl8Yx81vEq8abtzppCvei6iW0VuTJfSrb8qiYwGRfoElj8ucyehRedgjTIHdqcKOGy
	ngcFNUko+u2TLtudhX95oXTkYAs4rGsD8Wfnpm/jfWZd4b9rSlV3lJ+NNF6I0AlcpYKvWnJhmVJ
	lPkLXoVFBWKk+1fQmqtbtImDMZRS7YrpHePSydafJMOdEpKT30h8motd2sBYol5tNlDwYMeoHQ4
	vBq0zwAXpbHGU/Mm2zc3LF7ZY3asVhcLFtZ7vp3LPlof5VJaod1suS1XISiefHFqXnybWglZSfB
	AUg6z1uDDWJ3KhTua9NL5A8GhXx7Pq/iPgCZ5tTqDWPIBwhormvR3LedywZugRSBEOzCpvzvQ=
X-Received: by 2002:a05:6830:4391:b0:81e:b1d2:95f with SMTP id
 46e09a7af769-8664e8f4f4emr4990862a34.28.1797847219389; Mon, 21 Dec 2026
 02:00:19 -0800 (PST)
X-Mailing-List: syzbot@lists.linux.dev
List-Id: <syzbot.lists.linux.dev>
List-Post: <mailto:syzbot@lists.linux.dev>
List-Help: <mailto:syzbot+help@lists.linux.dev>
List-Subscribe: <mailto:syzbot+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:syzbot+unsubscribe@lists.linux.dev>
List-Owner: <mailto:syzbot+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <6831584b-e422-483f-a194-97718c1c7f86@mail.kernel.org>
In-Reply-To: <6831584b-e422-483f-a194-97718c1c7f86@mail.kernel.org>
From: Aleksandr Nogikh <nogikh@google.com>
Date: Mon, 21 Dec 2026 11:00:08 +0100
X-Gm-Features: Aa3M54p_ZP0U0V3bscbk5Zgqu_V76RCoMue_YFWfgmAjtB7Qh2DbRqJG0wKx7qA
Message-ID: <CANp29Y4kA15vFT-m0xYpFkYCyvEq7x7GRiAa8YeSugae7juR+g@mail.gmail.com>
Subject: Re: [PATCH RFC] bpf: Keep strided bounds consistent in reg_bounds_sync()
To: syzbot <syzbot@kernel.org>
Cc: syzkaller-upstream-moderation@googlegroups.com, syzbot@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

#syz reject

On Sun, Dec 20, 2026 at 11:58=E2=80=AFPM 'syzbot' via
syzkaller-upstream-moderation
<syzkaller-upstream-moderation@googlegroups.com> wrote:
>
> The BPF verifier tracks linear congruence bounds (base and step) on scala=
r
> registers alongside 64-bit intervals (r64), 32-bit intervals (r32), and
> known bits (var_off). Previously, reg_bounds_sync() called
> __update_bounds_from_step() only once at the end, after synchronizing r64=
,
> r32, and var_off. When a conditional jump such as a 32-bit refinement
> across multiple 2^32 windows or a BPF_JSET refinement leaves r32 or var_o=
ff
> disjoint from base + step * k while r64 remains wider than U32_MAX or not
> re-synced against var_off, simulate_both_branches_taken() fails to detect
> the empty intersection and does not prune the dead branch. Exploring that
> dead branch through a subsequent ALU instruction can shrink r64 or re-syn=
c
> bounds and collapse r64 or r32 to an empty interval, triggering a "verifi=
er
> bug: REG INVARIANTS VIOLATION (alu): range bounds violation" warning in
> reg_bounds_sanity_check().
>
> Factor the three-domain synchronization into __reg_bounds_sync() with ear=
ly
> range_bounds_violation() checks, and guard __update_reg64_bounds() agains=
t
> an empty r64 before querying reg_umin() and reg_umax() so empty bounds ar=
e
> never overwritten by ___mark_reg_known(). Update reg_bounds_sync() to
> alternate __update_bounds_from_step() and __reg_bounds_sync() for up to t=
wo
> iterations when step > 1, propagating step-snapped r64 bounds back into r=
32
> and var_off so inconsistent branches are pruned immediately. If
> __reg_bounds_sync() collapses the register to a constant, intersect it wi=
th
> the incoming base and step so an off-stride singleton collapses r64.
>
> If the bounds do not converge within two iterations or none of the
> candidate values (r64.base, r64.base + r64.size, or base) simultaneously
> satisfies r64, r32, var_off, and base + step * k, reset the stride with
> reg_step_reset() so an undetected wide-range dead branch cannot later
> collapse r64 or r32 in check_alu_op(). Add regression tests in
> tools/testing/selftests/bpf/progs/verifier_bounds_step.c for multi-window
> JMP32 and JSET refinements on strided registers.
>
> Fixes: 0892ef2a7ef3 ("bpf: Representation for intervals with steps")
> Assisted-by: Gemini:gemini-4-hydrogen Gemini:gemini-4-carbon Gemini:gemin=
i-3.8-flash syzbot
> Reported-by: syzbot+0b46b371ad54412a6e9a@syzkaller.appspotmail.com
> Closes: https://syzkaller.appspot.com/bug?extid=3D0b46b371ad54412a6e9a
> Link: https://syzkaller.appspot.com/ai_job?id=3Dd6a7270e-db96-418f-adcb-b=
c3295b1124d
> To: "Andrii Nakryiko" <andrii@kernel.org>
> To: "Alexei Starovoitov" <ast@kernel.org>
> To: <bpf@vger.kernel.org>
> To: "Daniel Borkmann" <daniel@iogearbox.net>
> To: "Eduard Zingerman" <eddyz87@gmail.com>
> To: <linux-kselftest@vger.kernel.org>
> To: "Kumar Kartikeya Dwivedi" <memxor@gmail.com>
> To: "Shuah Khan" <shuah@kernel.org>
> Cc: "Emil Tsalapatis" <emil@etsalapatis.com>
> Cc: "Ihor Solodrai" <ihor.solodrai@linux.dev>
> Cc: "John Fastabend" <john.fastabend@gmail.com>
> Cc: "Jiri Olsa" <jolsa@kernel.org>
> Cc: "Martin KaFai Lau" <martin.lau@linux.dev>
> Cc: "Song Liu" <song@kernel.org>
> Cc: "Yonghong Song" <yonghong.song@linux.dev>
>
> ---
> diff --git a/kernel/bpf/verifier.c b/kernel/bpf/verifier.c
> index 85fec1f38..856cf05ea 100644
> --- a/kernel/bpf/verifier.c
> +++ b/kernel/bpf/verifier.c
> @@ -2290,6 +2290,8 @@ static void __update_reg64_bounds(struct bpf_reg_st=
ate *reg)
>         bool umin_in_tnum;
>
>         cnum64_intersect_with(&reg->r64, cnum64_from_tnum(reg->var_off));
> +       if (cnum64_is_empty(reg->r64))
> +               return;
>
>         /* Check if u64 and tnum overlap in a single value */
>         tnum_next =3D tnum_step(reg->var_off, reg_umin(reg));
> @@ -2372,16 +2374,17 @@ static void __update_bounds_from_step(struct bpf_=
reg_state *reg)
>
>  static bool range_bounds_violation(struct bpf_reg_state *reg);
>
> -static void reg_bounds_sync(struct bpf_reg_state *reg)
> +static void __reg_bounds_sync(struct bpf_reg_state *reg)
>  {
> -       /* If the input reg_state is invalid, we can exit early */
> -       if (range_bounds_violation(reg))
> -               return;
>         /* We might have learned new bounds from the var_off. */
>         __update_reg_bounds(reg);
> +       if (range_bounds_violation(reg))
> +               return;
>         /* We might have learned something about the sign bit. */
>         __reg_deduce_bounds(reg);
>         __reg_deduce_bounds(reg);
> +       if (range_bounds_violation(reg))
> +               return;
>         /* We might have learned some bits from the bounds. */
>         __reg_bound_offset(reg);
>         /* Intersecting with the old var_off might have improved our boun=
ds
> @@ -2389,15 +2392,89 @@ static void reg_bounds_sync(struct bpf_reg_state =
*reg)
>          * then new var_off is (0; 0x7f...fc) which improves our umax.
>          */
>         __update_reg_bounds(reg);
> +}
> +
> +static bool cnum64_eq(struct cnum64 a, struct cnum64 b)
> +{
> +       return a.base =3D=3D b.base && a.size =3D=3D b.size;
> +}
> +
> +static bool cnum32_eq(struct cnum32 a, struct cnum32 b)
> +{
> +       return a.base =3D=3D b.base && a.size =3D=3D b.size;
> +}
> +
> +static bool reg_is_step_witness(const struct bpf_reg_state *reg, u64 val=
)
> +{
> +       return cnum64_contains(reg->r64, val) &&
> +              cnum32_contains(reg->r32, (u32)val) &&
> +              (val & ~reg->var_off.mask) =3D=3D reg->var_off.value &&
> +              imod((s64)val, reg->step) =3D=3D reg->base;
> +}
> +
> +static bool reg_has_step_witness(const struct bpf_reg_state *reg)
> +{
> +       return reg_is_step_witness(reg, reg->r64.base) ||
> +              reg_is_step_witness(reg, reg->r64.base + reg->r64.size) ||
> +              reg_is_step_witness(reg, reg->base);
> +}
> +
> +static void reg_bounds_sync(struct bpf_reg_state *reg)
> +{
> +       struct cnum64 prev_r64;
> +       struct cnum32 prev_r32;
> +       u16 base =3D reg->base;
> +       u16 step =3D reg->step;
> +       int i;
> +
> +       /* If the input reg_state is invalid, we can exit early */
> +       if (range_bounds_violation(reg))
> +               return;
> +
> +       __reg_bounds_sync(reg);
> +
> +       for (i =3D 0; i < 2; i++) {
> +               if (range_bounds_violation(reg))
> +                       return;
> +               if (reg->step <=3D 1) {
> +                       if (step > 1)
> +                               reg->r64 =3D cnum64_intersect_linear(reg-=
>r64, base, step);
> +                       return;
> +               }
> +               prev_r64 =3D reg->r64;
> +               prev_r32 =3D reg->r32;
> +               __update_bounds_from_step(reg);
> +               if (range_bounds_violation(reg))
> +                       return;
> +               if (cnum64_eq(reg->r64, prev_r64) && cnum32_eq(reg->r32, =
prev_r32))
> +                       break;
> +               prev_r64 =3D reg->r64;
> +               prev_r32 =3D reg->r32;
> +               __reg_bounds_sync(reg);
> +               if (cnum64_eq(reg->r64, prev_r64) && cnum32_eq(reg->r32, =
prev_r32))
> +                       break;
> +       }
> +
> +       if (range_bounds_violation(reg))
> +               return;
> +       if (reg->step <=3D 1) {
> +               if (step > 1)
> +                       reg->r64 =3D cnum64_intersect_linear(reg->r64, ba=
se, step);
> +               return;
> +       }
> +
>         /*
> -        * Both tnum and base+step define a sequence of points,
> -        * potentially w/o intersection, or intersecting after N
> -        * tnum_step()'s, where N can be large. On the other hand,
> -        * step+base *must* be in sync with r64 in order for
> -        * array traversal logic starting at reg_smin() to be sound.
> -        * Hence, place this as a final step in the reg_bounds_sync().
> +        * Both tnum/r32 and base+step define sequences of points that ma=
y
> +        * intersect only after arbitrarily many steps, or have an empty
> +        * intersection when r64 spans multiple 2^32 windows. Keep base+s=
tep
> +        * only if bounds converged (so reg_smin() stays on base + step *=
 k
> +        * for btf_struct_access()) and at least one candidate value is a
> +        * concrete witness in all four domains (r64, r32, var_off, base+=
step);
> +        * otherwise drop the stride so an undetected dead branch cannot =
later
> +        * collapse r64 or r32 during check_alu_op().
>          */
> -       __update_bounds_from_step(reg);
> +       if (i =3D=3D 2 || !reg_has_step_witness(reg))
> +               reg_step_reset(reg);
>  }
>
>  static bool const_tnum_range_mismatch(struct bpf_reg_state *reg)
> diff --git a/tools/testing/selftests/bpf/progs/verifier_bounds_step.c b/t=
ools/testing/selftests/bpf/progs/verifier_bounds_step.c
> index d824a5d48..05de400cb 100644
> --- a/tools/testing/selftests/bpf/progs/verifier_bounds_step.c
> +++ b/tools/testing/selftests/bpf/progs/verifier_bounds_step.c
> @@ -541,4 +541,93 @@ l_out_%=3D:                                         =
 \
>         : __clobber_all);
>  }
>
> +/*
> + * Multi-2^32 JMP32 equality refinement with a non-power-of-two stride
> + * (step=3D426+513) where no value in the range satisfies both w0 =3D=3D=
 0x76
> + * and x =3D=3D 426 (mod 513). Must prune the dead branch (or reset step=
 for
> + * wider ranges) rather than triggering REG INVARIANTS VIOLATION on ALU6=
4.
> + */
> +SEC("socket")
> +__success __log_level(2)
> +__naked void step_jmp32_multi_window_non_pow2(void)
> +{
> +       asm volatile ("                                 \
> +       call %[bpf_get_prandom_u32];                    \
> +       r0 &=3D 0xffffff;                                 \
> +       r0 *=3D 513;                                      \
> +       r0 +=3D -87;                                      \
> +       if w0 !=3D 0x76 goto l_wide_%=3D;                   \
> +       r0 +=3D -513;                                     \
> +l_wide_%=3D:                                             \
> +       call %[bpf_get_prandom_u32];                    \
> +       r0 &=3D 0x3ffffff;                                \
> +       r0 *=3D 513;                                      \
> +       r0 +=3D -87;                                      \
> +       if w0 !=3D 0x76 goto l_out_%=3D;                    \
> +       r0 +=3D -513;                                     \
> +l_out_%=3D:                                              \
> +       r0 =3D 0;                                         \
> +       exit;                                           \
> +"      :
> +       : __imm(bpf_get_prandom_u32)
> +       : __clobber_all);
> +}
> +
> +/*
> + * Multi-2^32 JMP32 equality refinement with a power-of-two stride and
> + * non-zero base (step=3D4+16). __reg_bound_offset() only captures the l=
ow
> + * 2 zero bits in var_off, so w0 =3D=3D 8 is not ruled out by tnum alone=
.
> + */
> +SEC("socket")
> +__success __log_level(2)
> +__naked void step_jmp32_multi_window_pow2_nonzero_base(void)
> +{
> +       asm volatile ("                                 \
> +       call %[bpf_get_prandom_u32];                    \
> +       r0 &=3D 0x3fffffff;                               \
> +       r0 *=3D 16;                                       \
> +       r0 +=3D 4;                                        \
> +       if w0 !=3D 8 goto l_wide_%=3D;                      \
> +       r0 +=3D -16;                                      \
> +l_wide_%=3D:                                             \
> +       call %[bpf_get_prandom_u32];                    \
> +       r0 &=3D 0x7fffffff;                               \
> +       r0 *=3D 16;                                       \
> +       r0 +=3D 4;                                        \
> +       if w0 !=3D 8 goto l_out_%=3D;                       \
> +       r0 +=3D -16;                                      \
> +l_out_%=3D:                                              \
> +       r0 =3D 0;                                         \
> +       exit;                                           \
> +"      :
> +       : __imm(bpf_get_prandom_u32)
> +       : __clobber_all);
> +}
> +
> +/*
> + * 64-bit JSET single-bit refinement narrows var_off to bit 1 =3D=3D 1 o=
n a
> + * register with {0, 513} (step=3D0+513). Must detect the empty intersec=
tion
> + * with var_off immediately instead of leaving r64=3D[513, 513] with bit=
 1
> + * set in var_off and crashing on the subsequent ALU64 op.
> + */
> +SEC("socket")
> +__success __log_level(2)
> +__naked void step_jset_disjoint_from_line(void)
> +{
> +       asm volatile ("                                 \
> +       call %[bpf_get_prandom_u32];                    \
> +       r0 &=3D 1;                                        \
> +       r0 *=3D 513;                                      \
> +       if r0 & 2 goto l_dead_%=3D;                       \
> +       goto l_out_%=3D;                                  \
> +l_dead_%=3D:                                             \
> +       r0 +=3D 0;                                        \
> +l_out_%=3D:                                              \
> +       r0 =3D 0;                                         \
> +       exit;                                           \
> +"      :
> +       : __imm(bpf_get_prandom_u32)
> +       : __clobber_all);
> +}
> +
>  char _license[] SEC("license") =3D "GPL";
>
>
> base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24
> --
> This is an AI-generated patch subject to moderation.
> Reply with '#syz upstream' to Sign-off the patch as a human author
> and send it to the upstream kernel mailing lists.
> Reply with '#syz reject' to reject it ('#syz unreject' to undo).
> Reply with '#syz hold' to stop reporting the bug further ('#syz unhold' t=
o undo).
>
> See https://goo.gle/syzbot-ai-patches for information about AI-generated =
patches.
> You can comment on the patch as usual, syzbot will try to address
> the comments and send a new version of the patch if necessary.
> syzbot engineers can be reached at syzkaller@googlegroups.com.
>
> --
> You received this message because you are subscribed to the Google Groups=
 "syzkaller-upstream-moderation" group.
> To unsubscribe from this group and stop receiving emails from it, send an=
 email to syzkaller-upstream-moderation+unsubscribe@googlegroups.com.
> To view this discussion visit https://groups.google.com/d/msgid/syzkaller=
-upstream-moderation/6831584b-e422-483f-a194-97718c1c7f86%40mail.kernel.org=
.
