Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=3; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798708372;
	b=os87WLOTvsqZPbe3ujURW8F7l+K3AZtLLJSD3Om6xrdiyIUuX0HJ0LYqT9TxWJ4PSvdo
	 cU96K3uW49M2oy1rhtUnlSv0kvy6nW6k3/5lCmKbH1ceEk1+C422uKJGGQhnO9KaeG0qh
	 6zACQONwuzP5ICX6mh4KPE9IkXLmFjTfuJuIjdvsKx96xbxzLilPk+oZUu6dDqJTfQZ+A
	 Zbgewc1MstzuFB5zbmrZAOLXlfQcz6mTh7s719jhMMw3GVSLNHHHIllFkuoNYd5krXbuz
	 AcIodlRCozMIyQu0M7s3bQ5dc3nH9KuOvIcEqk8cShWV+mk50TmBZfdcl/ILE8x53fw==
ARC-Message-Signature: i=3; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798708372;
	h=Received:Delivered-To:Received:DMARC-Filter:Received:DKIM-Signature:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=kbiQSCv88ZtYtm5QZFg0949a79dhZamMnW9pSbELN5I=;
	b=UafAw7SBRWGSaaimLL3+pxD2C3Pu8kqKSkkYFZdEOFZchVglvaaPta+GA1Bb8g8IRsWA
	 IlwGmBqC6waib32n6dI3AQC9vEwVbEWKHZd5SGsDeMFnDZiIDb3/F03JD3bJmQkQopp9I
	 uhrCx2oDp7i/eQ4ipnARu3ZYOh80BhY/w6YKHSlWJUZ7b3xgN0MdWuKu8t95b0FmRj5rY
	 V53yoRbOVIjQxbdVbkAMovFBirkN/hSsepisVWIvvT1re3Ko5SfrPewro3xfgClwqjlGe
	 oKVyERSMZFbuiLtcn7m8NUDqWHiv0RqNbG4Ekfy9493P1zPIq7WaqLxfdC+YtSm8SAw==
ARC-Authentication-Results: i=3; smtp.subspace.kernel.org; 
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=SmeGYjL8;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78478606A6A2
	for <syzbot@lists.linux.dev>; Thu, 31 Dec 2026 09:12:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=SmeGYjL8
Received: by smtp.kernel.org (Postfix)
	id 586C01F000DC; Thu, 31 Dec 2026 09:12:52 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.45
ARC-Seal: i=2; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=pass;
	t=1798708372;
	b=M80bQJ5ciJm4UJVsHjEmCKwZeiYAlqJdy5lS40v5LwBeotoeZQcpbiHx+uqFiC/nTd42
	 QCup9TJU9i9Ip2CfBJlLKLepUlcNIn+tIAYBNwm9fhPkkfTsMf2pC3KuOuBBE0wSJdwij
	 Cbk7n74eV++RvoA/OQlsgNNr8cBphd1Qn7efoUqz7y9CD8CkT2edCHj5FG1Rljte9AVGY
	 L+rFiy3O5DAtlyyOPgoQ0Ak5T6wWGjB4M6seFQNqRKF0ZLmlIK4vg41D/4RiYDf5pUG0n
	 Ttnz4r0JO8wG1USTcaiYwphS39loKedP0gjIiMoNeyKgBvHhv5J7rKKgZk5ZEM3juxw==
ARC-Message-Signature: i=2; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798708372;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=kbiQSCv88ZtYtm5QZFg0949a79dhZamMnW9pSbELN5I=;
	b=QtL7FpfthLXIkQUviThKHJdCGcYhBRavxVqIWB/TlpuvAHCOJqs8NziyGRXyKkJsyAkQ
	 vn0xj3wNumsEXC0U5NNfP7CL3TN43P7aasi3MwyFSTvUJlfNrof9ThIDEaiw2YqUHGD9d
	 fkKgvCb3F6vFWbgUowjdfKOHWD/noup9jIXHpzKhq9lNtx+5nigwFqc9yAryO6zQMvSjH
	 7ByaQKamgLyng8AGHvcdE+xsUvWsoBfaxFVOpHETqe2PLiUUBOHoOPArP+JaV9MNIa3gN
	 hROo1TwCkixIMu8DzPFh6fOCJByw2dfLeoQyulMG0P45b1qTvdtaeNQhLypYLMBtfBw==
ARC-Authentication-Results: i=2; smtp.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=SmeGYjL8;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.45
Received: from mail-ot1-f45.google.com (mail-ot1-f45.google.com [209.85.210.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id AD25C1F000DA
	for <syzbot@kernel.org>; Thu, 31 Dec 2026 09:12:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.kernel.org AD25C1F000DA
Authentication-Results: smtp.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=SmeGYjL8
Received: by mail-ot1-f45.google.com with SMTP id 46e09a7af769-866d2f23036so4085438a34.1
        for <syzbot@kernel.org>; Thu, 31 Dec 2026 01:12:51 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798708370; cv=none;
        d=google.com; s=arc-20260327;
        b=o2D+ygauD406jsODWK5uWTC7dJOADu4a+9ogtRozo4I+4N0nFCi0qEeSqgdrjPgQzO
         zWh28Za26IsjUZXn4T9V7+EHsKdBgBf6KdWJ/NGIxl8R8CWiaG8BM1/C8HR2GxxJg0BA
         3YPQKOlIVDyos+6Z4BRMF6bLWdEb0ArDfWdRNgj77AYfpgb6m8y5GEgQtf7aKojxy7em
         1crooRkX9T8VOe6XCzPFFxwBN/ISLKAe0Y6duUPemvL6YiHS/kFY/gUwVrUJ8qocEi+t
         uf/R0iepu2yrNwUMFH4kPoLA+WoNv9tUWc5PKHjJZQn7ZJ87Z4fJFgrQ2MQWRdJwFQpX
         Pk5w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=kbiQSCv88ZtYtm5QZFg0949a79dhZamMnW9pSbELN5I=;
        fh=2Ld/g5BVZzBadtquf8mrXl84q+iOtbUed/2ECOFnmmI=;
        b=sPDqQCjAg7yVuJp+zHHYTYk1y2aqRP+uXgEKcWHpM2n+3cC6EX5YpigpK3bodflbFE
         DaQtM0Hcb7xQMHVdbkJE8Udvn7VvUUSHgeLagu+9b+KiP8m932lNIuk6upMNDW3AhJvt
         FfEGS7ss18zOWfUfO4TT5CV2GKZBmR/FebCVCpqxzBIT7m6ZwXidsqJGlgylHFoTAedy
         KOhyY+UkibBKjqDxyU0+hvqe1CESLgC934uWbkTC7KqN7mXocH6l5AQNh3PA9WFmNTlg
         LXwlP63QPO2nE7lX3/E/7r+ON7VO8/Dulp/ZSj/hpWP8WXHwTUHWdKC73I4geZnICk96
         mxSg==;
        darn=kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798708370; x=1799313170; darn=kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=kbiQSCv88ZtYtm5QZFg0949a79dhZamMnW9pSbELN5I=;
        b=SmeGYjL8wYHsV2RPy5oXNSawHm45L/ajTt4jFP7yqodoVnxtr8iJrclOGUGz8LWbYr
         T9WbIjxQBidJ2leZGuagHLmjhD4iAvK7x42SCgh1ZjFh1FwAnyRm7Y3gqnAJpXa5fto+
         qDVz6d+zOFGJitx7Ryvi2hTNNsOjaIYvb4dzuVamoNLR5Q45yi3ef5vW/NXKuUcSavyL
         syUJDBwSIEVXgkZ6U8p0XsvDN4Lk1d9T3a2XmO/9o2nGtTphr8tOVD+SoAep8CT1Hn16
         hdMo2RzGZyR8EXjdMyfXj/4XSHkIXzJ9AiTKZ4BQ8PTZnpnWUTVyHpo1m20WYTSAriBq
         ANdQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798708370; x=1799313170;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kbiQSCv88ZtYtm5QZFg0949a79dhZamMnW9pSbELN5I=;
        b=HPKz2XKHiih+JPRgM5jwb+gSlIPQT4AzOdcK+AFi15jh7QtO3eJpYrlpMsTcDI/0ws
         V53fHWeIJ/K8PnzbRQ4UWt7/z2RsqWmW17HHAcPi/NGKy5SMh//zo4X1p7exLWsT0vc4
         wsuubGGVUA9yjJwryqceaAJyQnHRPYLK8wg/m38wLL/LVTzhvk4EmhA5/Y0MZlrx1ljZ
         V8XEQn+f4quev4f82+Mi6+jCaW0ZKscRRpwE9QQAzkpPEpYvFIgviYKoIRrpRo3axCG7
         eO2DDFsyGDHGHozRfSSfygV/DORKkN35Pg8E/6XjzGxHwvOS89sZYbhK3xaGEZ/O+Tmq
         S7Lw==
X-Gm-Message-State: AB4q+uHqCeKbtj6kdo4oho0d+aGxkFhT110axjuT6j7CALM0XSCzBaFO
	gfGLThp1IUvVKBDHIaaeYs8fUMeGx106KbONP0Hb+SGueHV4OLVjE/KS+9/TfeoffdeYH9im3tN
	wTuba6wIaZ8UAEo+TQMzKXX/IsG6o1Z6TN5Ls/HRVnwQflXvEk4wIXGkp
X-Gm-Gg: AZFdTZdLv7Ks4Z38CA29eoMsK2U45lF1c4bEBhgr3rSwZjihMfhC/K0X7TBHEkRPrcq
	SUMhjKihec+9f+X5IJxFE3KM5SN9NqBksxfr37+Df0YDoOFsYufIyPtAPqrIhCS+iYgPb2+d3Qv
	p8wNJiqv7X70OJ/1JnW18H8D0h1BwLXCKkqwU0XxMYHa3tlKM/YQB+MMdafBykXGGLW8HkQ/f57
	vxdh5qkTL4vl3wjNuq/e+tKreTprv1sfcUwt811ECs3xxAYMYr+afv0hGgqK9f+ef62TlNk7d7t
	4nvLY2FLYyGmgoFjQNNkiIHLBy6YKksWSLWff1MDMZWCU0c0kAdAwDaeukBUU0PhfwzotOTsJHg
	SRFF76paxFh/hhkm1Cyp1kN6xTQeK6FQpO7AP9tIvk63n9EFE7Uiy5UxyxTzxJRo8YsbEuG1BCQ
	Fhw4eqaEydHANjJ/2eIivdhif7tWCQ3Wxoqe1fV+s9ZQgTwKnDTv+2UfM7tfk2Qq7y1tr5waY5U
	vxsLq1gWwYFA3zZo2lqdU/KZA==
X-Received: by 2002:a05:6830:25c4:b0:866:5586:4644 with SMTP id
 46e09a7af769-86683fe06bemr17562444a34.6.1798708370052; Thu, 31 Dec 2026
 01:12:50 -0800 (PST)
X-Mailing-List: syzbot@lists.linux.dev
List-Id: <syzbot.lists.linux.dev>
List-Post: <mailto:syzbot@lists.linux.dev>
List-Help: <mailto:syzbot+help@lists.linux.dev>
List-Subscribe: <mailto:syzbot+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:syzbot+unsubscribe@lists.linux.dev>
List-Owner: <mailto:syzbot+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <8976ae41-fbce-4203-a4d7-1f23e34e0565@mail.kernel.org>
In-Reply-To: <8976ae41-fbce-4203-a4d7-1f23e34e0565@mail.kernel.org>
From: Aleksandr Nogikh <nogikh@google.com>
Date: Thu, 31 Dec 2026 10:12:38 +0100
X-Gm-Features: Aa3M54oy3lKuy3Sz67IwJyWKdTnaquztRlo6rI9jSP0HjAifzOU6E6bcOngFVA8
Message-ID: <CANp29Y4Z_--DOZTOQeO9qMpqr=1jBiWdzq8LWw+qgnxhxLO61A@mail.gmail.com>
Subject: Re: [PATCH RFC] wifi: cfg80211: fix BSS expiration when all entries
 are pinned
To: syzbot <syzbot@kernel.org>
Cc: syzkaller-upstream-moderation@googlegroups.com, syzbot@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

#syz reject

On Thu, Dec 31, 2026 at 9:46=E2=80=AFAM 'syzbot' via
syzkaller-upstream-moderation
<syzkaller-upstream-moderation@googlegroups.com> wrote:
>
> When inserting a new BSS entry into a full cache (rdev->bss_entries >=3D
> bss_entries_limit), __cfg80211_bss_update() calls
> cfg80211_bss_expire_oldest(), which skips entries with a non-zero hold
> count and hidden-SSID beacon entries that still have probe-response entri=
es
> linked on bss->hidden_list. If no expirable entry exists, oldest remains
> NULL and triggers WARN_ON(!oldest) in cfg80211_bss_expire_oldest(). Becau=
se
> bss_entries_limit was exposed as an unvalidated writable int module
> parameter, userspace could set it to zero or tiny values such as 1 (or
> negative values, which convert to large unsigned values when compared
> against u32 rdev->bss_entries). Even with a larger limit, having every
> cached BSS entry pinned is a legitimate runtime condition, for example wh=
en
> many BSS entries are held across interfaces or MLO links or after lowerin=
g
> the limit at runtime, and WARN_ON must not be used for conditions that ca=
n
> legitimately happen. In addition, checking the limit only after allocatin=
g
> new and calling cfg80211_combine_bsses() could leave existing
> probe-response entries linked to an uninserted hidden-SSID beacon entry i=
f
> expiration failed.
>
> Change bss_entries_limit to unsigned int and register it via
> module_param_cb() with param_set_uint_minmax() enforcing a range of 64
> (BSS_ENTRIES_LIMIT_MIN) to U32_MAX, while keeping param_get_uint() and th=
e
> uint parameter type metadata, so zero, negative, and overly small values
> are rejected. In cfg80211_bss_expire_oldest(), remove WARN_ON(!oldest) an=
d
> instead report the condition with a rate-limited wiphy_err_ratelimited()
> message (as pr_err-style logging should be used rather than WARN_ON for
> reachable runtime conditions) before returning false, which callers alrea=
dy
> handle gracefully by not caching the new entry.
>
> Move the capacity check and cfg80211_bss_expire_oldest() call to the star=
t
> of the new-entry branch in __cfg80211_bss_update(), reading
> bss_entries_limit with READ_ONCE() and jumping to free_ies on failure. Th=
is
> avoids unnecessary atomic allocation and hidden-SSID lookups, and prevent=
s
> cfg80211_combine_bsses() from attaching existing probe-response entries t=
o
> an uninserted beacon entry when expiration fails. Because expiration can
> now remove an entry even if a later allocation or combine step fails,
> increment rdev->bss_generation directly inside cfg80211_bss_expire_oldest=
()
> when __cfg80211_unlink_bss() succeeds.
>
> Fixes: 9853a55ef1bb ("cfg80211: limit scan results cache size")
> Assisted-by: Gemini:gemini-helium Gemini:gemini-4-carbon Gemini:gemini-3.=
8-flash syzbot
> Reported-by: syzbot+1354b6a9faab5d653492@syzkaller.appspotmail.com
> Closes: https://syzkaller.appspot.com/bug?extid=3D1354b6a9faab5d653492
> Link: https://syzkaller.appspot.com/ai_job?id=3D53cb3f09-80e1-444c-9ebc-9=
102ff1b0719
> To: "Johannes Berg" <johannes@sipsolutions.net>
> To: <linux-wireless@vger.kernel.org>
> To: "Johannes Berg" <johannes.berg@intel.com>
>
> ---
> diff --git a/net/wireless/scan.c b/net/wireless/scan.c
> index 09ed5d786..8a5d80946 100644
> --- a/net/wireless/scan.c
> +++ b/net/wireless/scan.c
> @@ -70,10 +70,25 @@
>   * the entries to a much smaller size (in order to generate more
>   * entries in total, so overhead is bigger.)
>   */
> -static int bss_entries_limit =3D 1000;
> -module_param(bss_entries_limit, int, 0644);
> +#define BSS_ENTRIES_LIMIT_MIN  64
> +
> +static unsigned int bss_entries_limit =3D 1000;
> +
> +static int bss_entries_limit_set(const char *val, const struct kernel_pa=
ram *kp)
> +{
> +       return param_set_uint_minmax(val, kp, BSS_ENTRIES_LIMIT_MIN, U32_=
MAX);
> +}
> +
> +static const struct kernel_param_ops bss_entries_limit_ops =3D {
> +       .set =3D bss_entries_limit_set,
> +       .get =3D param_get_uint,
> +};
> +
> +module_param_cb(bss_entries_limit, &bss_entries_limit_ops,
> +               &bss_entries_limit, 0644);
> +__MODULE_PARM_TYPE(bss_entries_limit, "uint");
>  MODULE_PARM_DESC(bss_entries_limit,
> -                 "limit to number of scan BSS entries (per wiphy, defaul=
t 1000)");
> +                "limit to number of scan BSS entries (per wiphy, default=
 1000)");
>
>  #define IEEE80211_SCAN_RESULT_EXPIRE   (30 * HZ)
>
> @@ -510,17 +525,17 @@ static bool cfg80211_bss_expire_oldest(struct cfg80=
211_registered_device *rdev)
>                 oldest =3D bss;
>         }
>
> -       if (WARN_ON(!oldest))
> +       if (!oldest) {
> +               wiphy_err_ratelimited(&rdev->wiphy,
> +                                     "cannot expire oldest scan BSS entr=
y, all %u entries are pinned\n",
> +                                     rdev->bss_entries);
>                 return false;
> -
> -       /*
> -        * The callers make sure to increase rdev->bss_generation if anyt=
hing
> -        * gets removed (and a new entry added), so there's no need to al=
so do
> -        * it here.
> -        */
> +       }
>
>         ret =3D __cfg80211_unlink_bss(rdev, oldest);
> -       WARN_ON(!ret);
> +       if (!WARN_ON(!ret))
> +               rdev->bss_generation++;
> +
>         return ret;
>  }
>
> @@ -2060,6 +2075,10 @@ __cfg80211_bss_update(struct cfg80211_registered_d=
evice *rdev,
>                 struct cfg80211_internal_bss *new;
>                 struct cfg80211_internal_bss *hidden;
>
> +               if (rdev->bss_entries >=3D READ_ONCE(bss_entries_limit) &=
&
> +                   !cfg80211_bss_expire_oldest(rdev))
> +                       goto free_ies;
> +
>                 /*
>                  * create a copy -- the "res" variable that is passed in
>                  * is allocated on the stack since it's not needed in the
> @@ -2113,12 +2132,6 @@ __cfg80211_bss_update(struct cfg80211_registered_d=
evice *rdev,
>                         }
>                 }
>
> -               if (rdev->bss_entries >=3D bss_entries_limit &&
> -                   !cfg80211_bss_expire_oldest(rdev)) {
> -                       bss_ref_put(rdev, new);
> -                       return NULL;
> -               }
> -
>                 /* This must be before the call to bss_ref_get */
>                 if (tmp->pub.transmitted_bss) {
>                         new->pub.transmitted_bss =3D tmp->pub.transmitted=
_bss;
>
>
> base-commit: 87b69755cfd30f028f8f8822a7f1ea88036f7d88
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
-upstream-moderation/8976ae41-fbce-4203-a4d7-1f23e34e0565%40mail.kernel.org=
.
